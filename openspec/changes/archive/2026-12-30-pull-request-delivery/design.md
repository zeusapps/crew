# Design

## Context

- `roles/workflow.md`, "Commits": with `commits.flow` `pull-request`, the user approves the push and the pull request at gate B. The PM pushes, opens the pull request with `gh pr create`, or with `az repos pr create` when the Azure add-on is on, records the link, and waits. It never merges or approves. A red CI run is a finding of the change.
- `roles/pm.md`: gate B always waits for the user before a push. "When the user is away" keeps that stop.
- The roadmap's shared decision puts the user's gates in the base, which nothing turns off.
- The profile already registers skills (`skills`, with `name` and `when`). An add-on with `readers: pm` can add a step for the PM, for example after the merge. It cannot replace a command of the base.
- The Azure add-on is about cloud resources with `az`. The host of a repository's code is a different matter.
- The user decided on 2026-12-30 that a project may replace the stop before a pull request, through a setting. The user did not decide the form.
- No pull request has run under Crew. This design comes from reading.

## Goals / Non-Goals

**Goals:**

- A project on any host can open its pull request the way its team does, with no host name in Crew's base except the default, `gh`.
- A project can move the user's review of the result into the pull request.
- Code that changes after the push still goes through the developer and an independent recheck.
- No setting lets the PM put code on the base branch without a person's decision.

**Non-Goals:**

- A general way to redefine the steps of the loop.
- Host work that Crew would have to know: labels, reviewers, drafts, tracker states.

## Decisions

### 1. One skill for the host's part of a pull request

- `commits.pullRequestSkill` names a skill that the profile registers in `skills`. It is valid only with the `pull-request` flow.
- The PM uses the skill for these operations, and runs no host command itself:
  - push the change branch;
  - open the pull request into `commits.defaultBranch`;
  - read the state of the pull request (open, merged or closed), the result of its checks, and its comments.
- The PM gives the skill the change branch, the base branch, and the title and the description, which the PM writes in plain words.
- The PM takes back the link, the pushed commit and the result of the checks, and records them in the ledger's Completion section.
- Whatever else the team does at that moment (labels, reviewers, a draft state, a tracker status) is the skill's own content.
- Without the setting, the PM does the same operations with `gh`.
- `az repos pr create` leaves the base. A project on that host names a skill.

Alternatives:

- Keep a list of hosts in the base. Rejected: the base would name each host, and a project could not add one.
- Move the `az repos` sentence into the Azure add-on. Rejected: a product can use that cloud and keep its code on another host.
- A second setting for a skill that runs after the merge, as the read proposed. Rejected: an add-on with `readers: pm` already adds a step after the merge, and it relaxes no rule. The how-to says so.

### 2. Limits that the skill cannot widen

Whatever the skill's text says, the PM does not:

- merge or approve the pull request;
- push the change to another branch than the change branch;
- change an implementation file itself;
- force a push without the user's word;
- write, answer or resolve a comment in the user's name without the user's word;
- archive or release without the user's approval.

These limits hold for the whole flow, with or without a skill and with either approval value. The workflow writes them once.

When the skill's text asks for one of these, the PM leaves it out and tells the user, as for every conflict between a project's text and Crew.

### 3. Standing approval is one entry with two values

- `commits.pullRequestApproval` is `ask` (the default) or `standing`. It is valid only with the `pull-request` flow.
- With `ask`, nothing changes: the PM stops at gate B.
- With `standing`, the PM pushes the change branch and opens the pull request without that stop, when every condition of decision 4 holds. The user tries and reviews the result in the pull request.
- After it opens the pull request, the PM tells the user: the link, what now works, what was checked and on which system, and which findings are deferred. This is the report of gate B, without the question.
- The ledger gets a row in User decisions that starts with `Standing approval:`, so that it does not read as a decision of that moment. The Stage line goes from `5. Accept` to `6. Close; waiting for the pull request <link>`.

Alternatives:

- A delivery flow that the project defines: for each step after acceptance, the skill that does it and whether the PM asks first. Rejected: only one step has a real choice. A merge, an archive and a release are never covered, so "ask first" applies to the pull request alone. A free flow would also let projects drift apart, which the roadmap's rule "closed for change, open for extension" prevents. What is built is the one-setting form plus the skill of decision 1.
- The value name `when-checks-pass`. Rejected: it suggests the CI run, which starts only after the push.
- A third value for a draft pull request. Rejected for now: a draft is a host matter. A project's skill may open one, and the user then marks it ready. The how-to says so.

### 4. The conditions and the limits of standing approval

Standing approval applies only when all of these hold. Otherwise the PM stops at gate B, as with `ask`.

1. The change is not unattended work, and the user approved its plan at gate A in person. A plan that the PM approved in the user's place does not qualify. A change that the user named for unattended work after they approved its plan does not qualify either: the main requirement that unattended work waits before a push stays as it is.
2. The completion criteria of the workflow hold, and the change is committed on its branch.
3. No finding and no question waits for the user.
4. No required check is unverified or not performed. This includes a visible check that the user did not allow, and a platform check that did not run.
5. The change starts from the base branch, not from the branch of another change.

It covers the push of the change branch and the pull request. It covers a later push of new commits to the same branch when the same conditions hold for the new target.

It never covers a merge, an approval of the pull request, a forced push, a push to another branch, an archive or a release. After the team merges, the PM asks before the archive, as today.

Reason for condition 1: with unattended work and standing approval together, no person would see the plan or the result before the team does. Alternative: allow it. Rejected as the default; the user can decide otherwise at gate A of this change.

### 5. Comments on an open pull request

- The PM is not a watcher. Each time it resumes a change whose Stage line says that it waits for the pull request, it reads the state, the checks and the new comments, with the skill or with `gh`.
- A comment that asks for a change becomes a finding. The PM gives it the next `PR-` ID. The Source cell holds the link of the comment. The PM sets the severity and the blocking cell at triage.
- A comment with a clear fix inside the agreed scope goes to the developer, as a gated finding does today. The severity gate does not apply to such a finding, because a person asked for the change: a rename goes to the developer too. A comment that would change agreed behavior or scope, a comment that the PM would decline, and a question to the author wait for the user. The PM gives a recommendation and, where an answer is needed, a draft of it.
- QA rechecks the fix before the push, because the reporter is a person. The fix is a new commit on the change branch. The PM rewrites no pushed commit without the user's word.
- The push of a fix: with `ask`, the PM asks before each push. With `standing`, decision 4 covers it.
- `fixRounds` applies to a `PR-` finding as to any other.
- A conflict with the base branch is a finding of the change too.

Alternatives:

- The skill handles the review. Rejected: implementation edits would pass outside the developer and the recheck.
- Every comment waits for the user. Rejected for a clear fix: the workflow already sends a clear fix to the developer without a question, and the user sees the result in the pull request.

### 6. The pull request's text

- Before the PM opens a pull request or changes its title or description, it reads that text in its hygiene search: secrets, quotes of the user and private context.
- In overlay mode the text names no file of the store, no report and no finding ID, because the team does not have them.
- The rule holds for both values of the approval setting. With `standing`, nobody else reads the text before the team does.

### 7. The shared decision of the roadmap

"Base, settings and add-ons" changes in three places:

- **Base:** gate A, and a person's decision before anything reaches the base branch. The PM never merges or approves a pull request.
- **Settings:** the stop of gate B before a pull request is a default. `commits.pullRequestApproval` replaces it, and `commits.pullRequestSkill` says who does the host's part.
- A dated note gives the user's decision of 2026-12-30 as a paraphrase.

`roles/workflow.md`, "Layers, review settings and add-ons", gets the same change in its examples of the base and its list of settings.

### 8. `crew check`

- `commits` accepts the keys `pullRequestSkill` and `pullRequestApproval`.
- Errors: a `pullRequestSkill` that is not the name of a registered skill; a `pullRequestApproval` other than `ask` or `standing`; either entry with a flow that is not `pull-request` (a missing `flow` is `merge`).
- The check does not look for the skill's folder. A skill may be at the user level, which the check does not read.

### 9. Client parity

| Feature | Claude Code | Codex |
| --- | --- | --- |
| The pull request skill | A skill in `.claude/skills/` or `~/.claude/skills/` | A skill in `.agents/skills/` or `~/.agents/skills/`. A project that uses both clients supplies it for both |
| The default without a skill | `gh` | `gh` |
| Standing approval, comments as findings, the text check | `roles/workflow.md` and the PM output style | `roles/workflow.md` and `roles/pm.md` |
| `crew check` | `crew.ps1` | The same script |

## Risks / Trade-offs

- [The design comes from reading, and no pull request has run under Crew] → Build this change after the first trial in a team repository, with the pull request opened by hand. Revise this plan first when the trial shows something else.
- [A project's skill does more than the host's part] → Decision 2 binds the PM. Nothing enforces it in the skill.
- [With `standing`, text and code reach the team before the user reads them] → The conditions of decision 4, the text check of decision 6, and the rule that the PM never merges.
- [The PM takes a comment for a clear fix when it is not] → QA rechecks the fix, `fixRounds` limits the rounds, and the reviewer sees the result in the pull request.
- [A profile relied on `az repos` from the base] → None is known. The how-to says what a skill for another host must do and give back.
