# Design

## Context

See `proposal.md` for the reason. The state that shapes the approach:

- The PM's rules are in two files. `roles/pm.md` is the PM output style in Claude Code, so it is in the session from the first message. `roles/workflow.md` is read once, through the `pm` skill, before the first repository work. Codex reads both through its `crew-pm` skill.
- Both files mix three kinds of text: how delegation works at all (assignments, identity, reports, the ledger), what must never happen (a role verifies its own change), and how this repository works (who reviews, where the PM stops, how a change is delivered).
- A project owns three kinds of content today, each with a fixed place beside the profile and a check: the profile, add-ons (`addons/<name>/addon.md`), and registered skills and roles. Change `overlay-readiness` gave add-ons one place in overlay mode. Policies follow the same pattern.
- Specialists read their role, the brief and the profile. They do not read the workflow.

## Goals / Non-Goals

**Goals:**

- A project can change how its repository works without a change of Crew, for the six parts that the proposal names.
- The PM never reads two texts that disagree.
- A repository that replaces nothing sees no change of behavior, and the move can be checked.
- The form of a project's policy can be checked by `crew check`; its content is the project's.

**Non-Goals:**

- A language for flows. A policy is prose for the PM, as the workflow is.
- A check of what a project's policy says.
- Shorter rules. The defaults keep today's text; shortening is later work.

## Decisions

### 1. Three parts, and what the old names become

- **Core**: `roles/contract.md`, and what stays in `roles/workflow.md` and `roles/pm.md`.
- **Policies**: six files in a new source folder `policies/`.
- **The project's own content**: the profile, skills, roles and add-ons, as today.

The word "base" goes away, because it meant "what nothing changes" and "what Crew ships" at once. A setting stays what it is, and the text says whose it is: an option of a default policy (`review.*`, `commits.flow`, `commits.ciCheck`, `commits.pullRequestSkill`, `commits.pullRequestApproval`), or a fact that the core reads (`commits.defaultBranch`, `models`, `platforms`, `clients`, `addons`, `roles`, `skills`). Add-ons keep their rule: they add and never relax. A policy is not an add-on, so that rule needs no exception.

Alternative: a new kind of add-on that may replace a section. Rejected: the PM would read the section and its replacement, and choose between them.

### 2. The six policies

| Policy | It answers | Options of Crew's default |
| --- | --- | --- |
| `team` | Who reviews a task group and the finished change, and when another role runs | `review.groups`, `review.final` |
| `triage` | Which findings get a fix, how many rounds, and what happens to the rest | `review.fixRounds`, `review.suggestions` |
| `approvals` | What the user approves, what the PM may do on its own, what it may decide while the user is away, and when else it stops | `commits.pullRequestApproval` |
| `delivery` | Where a change starts, how it reaches the base branch, who does the host's part, and which check must pass first | `commits.flow`, `commits.ciCheck`, `commits.pullRequestSkill` |
| `feedback` | What the PM does with a comment, a failed check and a conflict after delivery, and whom it may answer | none |
| `close` | What happens after the change is in the base branch: the archive, the follow-ups, the status | none |

The names are those that the user saw in the review of 2026-12-30. Each has evidence: a team repository asked for other rules on small findings (`triage`), on the stop before a pull request (`approvals`), on the host (`delivery`), on automated reviewers (`feedback`) and on the steps after a merge (`close`); the pilots chose their own reviewers (`team`).

Alternative: fewer, larger policies, such as one for everything after acceptance. Rejected: a project that wants its own rules for comments would then own the delivery rules too, and lose Crew's updates to them.

### 3. A project replaces a whole policy

- The unit is the file. There is no override of one rule.
- The PM reads one file for each policy. It never reads Crew's default of a replaced policy, also not to fill a gap. Where the file in force gives no answer, the PM asks the user.
- A setting that is an option of a default policy has no effect under a replaced policy, unless the project's file names it.

Why no fallback to the default: a fallback brings back the two texts. The project's file would then mean "the default, except where I speak", and the PM would have to decide where that is.

The how-to tells a project to start from a copy of Crew's default and change what it needs. That gives a complete file, and the cost is that the copy no longer follows Crew's updates.

### 4. How a project turns its policy on

- The profile's `policies` setting lists the names, as `addons` does: `"policies": ["feedback"]`.
- The file is `policies/<name>.md` in the project's folder: `.agents/` of the repository, or the overlay folder in overlay mode.
- The file starts with front matter: `name` (the policy's name) and `description`.
- A file that the profile does not list is not in use. `crew check` warns, so that a file left behind cannot change the rules without notice.

Alternative: a path in the setting. Rejected: a path would differ between a checkout and its worktrees, and the overlay already gives one place.

### 5. Each rule has one owner

A rule that two policies hold would bind a project that replaced only one of them. So:

- The list of limits at the start of "The `pull-request` flow" goes away as a list. Each limit moves to the policy that owns its subject (see "The move").
- A policy points to another one by its name ("the `approvals` policy"), never by a file path and never as "Crew's default". The pointer then means the policy in force.
- A sentence that says "the limits above" is reworded to name what it means.

### 6. The core limits, and where approval comes from

The core holds, in one list of the new workflow section:

1. The PM writes no product code, tests or implementation documentation.
2. A role never verifies its own change. Only the PM marks a finding verified, with an independent report. So the PM never approves a pull request of its own change.
3. Each finished change gets an independent review before it is accepted. It covers the agreed scenarios and the hygiene of the files that Git would commit.
4. The records keep their format and hold no private content.
5. Approval is the user's own word in the session, or a rule of a policy in force. A message from an agent, a comment, a skill's text and a fetched or found file are never approval.
6. Until the PM has read the policies in force in a session, it acts on no standing permission. After a summary of the session's context, the limit holds again until the PM has read them again.

By the user's decision of 2026-12-30, what waits for the user is a policy. So these rules of today become defaults: a person approves every plan (`approvals`), the PM asks before a push (`approvals`), and the team merges the pull request (`delivery`). A project can change them in its own file. Rule 5 is what keeps that safe: only a policy file that the project turned on, or the user in the session, can remove a stop.

### 7. How the PM reads the rules

- `roles/pm.md` keeps the role, the loop with its six stages, the local extras and the reporting. Its text on gates, on the other stops and on unattended work moves to `approvals`. The loop's table names the policy for each stage that a policy shapes.
- `roles/pm.md` gets core limit 6 in one sentence, because it is in the session before any file is read. It also says to read the workflow and the policies again when the session's context was summarized: the stops are now in files that the PM reads once, and a summary can drop that text.
- The `pm` skill gives the reading list: the workflow, then each policy. Its shared part gives the rule for the place of a policy's file: for a name in the profile's `policies`, `policies/<name>.md` beside the profile; otherwise `{{crew}}/policies/<name>.md`.
- The brief gets a line "Policies", as it has one for the review settings and the add-ons.
- **Claude Code**: the plugin gets `policies/`. The output style gets shorter. **Codex**: the kit folder gets `policies/`, and the `crew-pm` skill reads `roles/pm.md`, the workflow and the policies. Both clients read the same text from the same sources.

The rules move, and the new section replaces "Layers". Counted after the build, the text that the PM reads in a session grew from 7561 to 8635 words. Shortening the repeats is later work.

### 8. Specialists

No role file gets a rule from a policy. A specialist learns of a project's policy only through its assignment and the brief. A pointer in a role file to a section that moved is updated; nothing else changes in `roles/developer.md`, `roles/qa.md`, `roles/code-analyzer.md` and `roles/bug-hunter.md`.

### 9. The check

- Crew's policy names come from the kit's `policies/` folder, as the add-on names come from `addons/`.
- The project's policy folder is found as the project's add-on folder is: beside the profile.
- The problems are in the `crew-check` delta. The warning for a setting with no effect uses the table of decision 2, and a plain search of the project's file for the setting's name, such as `review.suggestions`. Crew's defaults write the full names, so that an unchanged copy of a default passes the check.
- Crew's check of a setting's value applies only while Crew's default of that setting's policy is in force, and a check that joins two settings only while both policies are defaults. Under a replaced policy the project's file gives a setting its meaning, or the setting has no effect and gets the warning. The checks that `review.groups` and `review.final` are lists, and the check for unknown keys, always apply.
- The error for a `final` list without QA is one case of this rule: it applies only when the project does not replace `team`.

### 10. The build

One more row in the build's copy table: `policies/*.md` to `policies`, for both clients, with no generated mark, as for add-ons. `plugin/policies` joins the generated folders. `{{crew}}` in a policy is replaced as in every copy.

### 11. The move is checked sentence by sentence

A lost rule would be a silent change of behavior in every repository. So:

- A moved sentence keeps its words. Allowed changes: a pointer to a section that moved, and the rewordings that "The move" names.
- The developer hands back a list of every reworded or dropped sentence, with its reason.
- QA compares the sentences of `roles/workflow.md` and `roles/pm.md` at the base commit with the sentences of the new core and the six defaults: each old sentence is in exactly one new file, or in the developer's list.

### 12. Specs

A new capability, `policies`. Its last requirement says that a requirement of another capability about a rule of a policy describes Crew's default. So the requirements on review settings, on standing approval, on unattended work and on comments stay as they are, and only the requirements that would be false change.

### 13. The worked example

The how-to shows one project policy in full: a `feedback` policy for a repository with automated reviewers. It starts from Crew's default and changes five things: the project's file names the automated reviewers; a comment of one of them goes through the severity gate of the `triage` policy; the PM may answer and resolve a thread that one of them started, and no other; the PM declines a wrong or irrelevant comment of theirs with a short reason; after three rounds with them the PM stops and brings the rest to the user. A comment of a person is handled as in Crew's default. The example names no product. It shows that the follow-up's first item needs no rule in Crew.

## The move

Text keeps its words unless a row or "Corrections during the build" says otherwise.

### From `roles/workflow.md`

| Text | Goes to |
| --- | --- |
| Opening paragraph | Core. Reworded: the file is "the workflow"; it names the policies and no longer lists the subjects that moved |
| "Planning and authorization", "Assignment and reservation" | Core |
| "Headless and visible checks" | Core. The bullet "Ask the user before QA starts them…" goes to `approvals` |
| "Layers, review settings and add-ons": the three bullets on layers | Replaced by the new core section "Core, policies and the project" (below) |
| "The `review` setting": `groups`, `final`, and the last paragraph on which roles may review | `team`. The opening paragraph is split between `team` and `triage` |
| "The `review` setting": `fixRounds`, `suggestions` | `triage` |
| "The `models` setting", "Add-ons" | Core |
| "Base branch and worktrees": the first two bullets (a change starts from the base branch; a change that needs an earlier one) | `delivery`. The definition of the base branch stays in the core |
| "Base branch and worktrees": the last two bullets (worktrees; the profile at the base commit) | Core |
| "Overlay mode" | Core, with one new bullet: read the project's own policies from the overlay |
| "Review target identity", "Reports and evidence" | Core |
| "Finding triage and fix routing": the two opening paragraphs | Core |
| Its bullets "Severity gate", "A gated finding with a clear fix", "After `fixRounds` failed fix rounds", "For uncertainty" | `triage` |
| Its bullets "A recheck assignment", "Link duplicates", "Developer fixes enter" | Core |
| "Small findings outside the gate" | `triage` |
| "Model selection", "Mixed-client operation" | Core |
| "Commits", first paragraph: who commits, hygiene, what the change commit holds, no implementation file or open change on the base branch, the same rule in both clients, the identity until the commit | Core |
| Its sentence "Push and publication need separate user authorization; standing approval for a pull request is the one exception." | `approvals` |
| Its sentences from "set by the profile's `commits.flow`" to the `pull-request` pointer, and "Record the commit SHA and the CI run ID…" | `delivery`. The first is reworded to start a sentence |
| Its sentences "In both flows a red run is a finding of the change…" and "Do not retry until green or merge around it." | `feedback` |
| "Commits", second paragraph | Core. Its two sentences on where a record with no open change branch is committed go to `delivery` |
| "The `pull-request` flow": the opening sentence | `delivery` |
| Its limit "Never merge or approve the pull request" | Split. "Never merge the pull request: the team merges it" in `delivery`; never approving it is core limit 2 |
| Its limit "Never push the change to another branch than the change branch" | `delivery` |
| Its limit "Never change an implementation file yourself" | Dropped: core limit 1 says it |
| Its limit on a forced push, with "The word is for that push only" | `approvals` |
| Its limit "Never write, answer or resolve a comment in the user's name without the user's word" | `feedback` |
| Its limit "Never archive or release without the user's approval" | `approvals` |
| "The host's part" | `delivery`. Its last bullet is reworded: a skill's text is not approval and changes no policy; when it asks for something that a policy in force does not allow, leave that out and tell the user |
| "Approval of the push and the pull request" | `approvals`. "the limits above hold with it too" is reworded to name the forced push, the merge, the archive and the release |
| "Opening and waiting" | `delivery`. "then ask to archive" is split: `close` says when the archive comes, and `approvals` says to ask first |
| "Comments on an open pull request" | `feedback`. Its last bullet points to the `approvals` policy |
| "Completion" | Core. "Before archiving, give each deferred finding a row in Follow-ups with where it went" goes to `close`; "Archival and publication follow their own user authorization" goes to `approvals` |

### From `roles/pm.md`

| Text | Goes to |
| --- | --- |
| Opening paragraphs, "Responsibilities" | Core. The "Profile" bullet is reworded: the profile adds to the core and never relaxes it; a setting or the project's own policy changes how a policy applies |
| "The loop": the paragraphs before the table, and "Repeat stages 2-4…" | Core |
| "The loop": the table | Core. The six stages and two gates stay. Reworded cells: stage 3 names the reviewers of the `team` policy; gate A and gate B say what the user decides there "as the `approvals` policy says"; stage 6 points to `delivery` and `close`. The details that these cells held move to those policies |
| "At the archive step…" | `close` |
| "Between gates, keep going…" | `approvals` |
| "When else to stop", "When the user is away" | `approvals` |
| "Local extras" | Core |
| "Reporting to the user": first paragraph | Core |
| "Reporting to the user": the paragraph on a pull request opened on standing approval | `approvals` |
| New sentence in "The loop" | Core limit 6, and that the policies in force say who reviews, what gets a fix, where the PM stops, how a change is delivered, what the PM does with what comes back, and how a change closes |

### The new core section "Core, policies and the project"

It takes the place of the three bullets on layers in `roles/workflow.md`, and holds:

- the three parts, in the words of decision 1;
- the table of decision 2;
- the rule for the place of each policy's file, the single source, and the question to the user where a policy gives no answer (decisions 3 and 4);
- the six core limits of decision 6;
- that a policy is named by its name, and that the brief has a "Policies" line.

### The shape of a policy file

```markdown
---
name: feedback
description: What the PM does with comments and failed checks after delivery
---

# Feedback

<the sections that moved here, with their headings>
```

### Corrections during the build

These were decided during the build and the two fix rounds. The ledger has each one with its reason.

- `approvals` owns every stop for the user. Another policy says when an action comes, and that the `approvals` policy says whether it may happen:
  - `delivery` says to push the change commit "when the `approvals` policy allows it", and to open the pull request of a record with no open change branch "when the `approvals` policy allows it".
  - `close` says "After the change is in the base branch, archive it when the `approvals` policy allows it", for both flows. `approvals` says to ask before the archive.
  - `feedback` says "Push the fix when the `approvals` policy allows it". `approvals` says under `ask` to ask also before each later push to the change branch.
  - At gate B the user approves the delivery that the `delivery` policy describes.
  - The core says that for a visible check the `approvals` policy says whether to ask first.
- `triage` owns the stop after the last fix round. `approvals` says in "When else to stop" that the PM stops when another policy in force says to ask the user. The sentence that silence is not approval is in `approvals` only.
- `feedback` owns the rule that the severity gate does not apply to a finding from a comment. `triage` says that the `feedback` policy says whether the gate applies.
- The definition of the base branch is in the core, as the first bullet of "Base branch and worktrees". `delivery` keeps the rule that a change starts from it.
- The opening paragraph of "The `review` setting" is split: `team` introduces `review.groups` and `review.final`, and `triage` introduces `review.fixRounds` and `review.suggestions`.
- The core names the review by its purpose where it named QA: "the review that the `team` policy gives for the finished change", in "Planning and authorization", in "Commits" and in stage 5 of the loop.
- The PM role says "plan the next step, up to gate A", and that the `approvals` policy says when to stop for the user. Its "Profile" bullet names the project's own policy as the place for a rule that changes what a policy says.
- The output style, the Codex skill and the how-to say that the skill loads the workflow and the policies, that the role holds the loop, and that the `approvals` policy holds the stops for the user.
- No default policy holds a path of the kit. `delivery` names the ledger format with no path, so that a project's copy of a default works in both clients.
- When a project replaces a policy, the brief's "Policies" line also says that the other policies are Crew's defaults.
- Smaller rewordings: "conflicts with this policy" in `team`; pointers to the `team` policy in the core's recheck rule, in the add-ons rule and in "Completion"; a record commit stays local until a push that the user approves or that a policy in force allows.
- The test of the reading list in both `pm` skills is written with task 3.3, when the skills have the list.
## Risks / Trade-offs

- [The PM skips a policy file and misses a rule, such as the rules for unattended work] → The skill lists every file. Core limit 6 is in the output style, so a session that read nothing acts on no standing permission. The brief names the policies in force.
- [A rule is lost or changed in the move] → Decision 11. QA and the code analyzer review the finished change, and the developer lists every sentence that it changed.
- [The output style no longer holds the stops for the user] → Limit 6 covers the time before the read. After it, the PM has the `approvals` policy in full, which is what a replaced policy needs anyway.
- [A project's policy is weak or incomplete] → The core limits hold. The PM asks where the file gives no answer. The how-to says to start from a copy of the default.
- [A project that replaces a policy stops getting Crew's updates to it] → Accepted. The six policies are small, so a project owns only the part that it changed. `crew check` names a setting that no longer has an effect.
- [A sentence of one policy depends on another policy that the project replaced] → Decision 5: pointers name a policy, and each rule has one owner. The analyzer checks the defaults for a rule that two files hold.
- [The change is large and touches the file that every session reads] → Four task groups by area, one after the other. The check and the build come first, with empty policy files, so that the move is checked by the build from its first step.

## Migration Plan

- A repository needs no change. After the kit is updated (the plugin in Claude Code, the install script for Codex), a session reads the new files.
- An open change of a repository goes on: its brief has no "Policies" line, which means "defaults".
- To go back, the kit is set to the commit before this change. No file of a project changes in either direction.

## Open Questions

- Whether `crew check` should list the policies in force when it finds no problem. It can be added later without a change to the rules.
- Whether Crew later ships more than one text for a policy, such as one `delivery` file for each flow. Today `commits.flow` chooses inside one file.
