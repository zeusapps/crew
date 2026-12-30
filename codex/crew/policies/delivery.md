---
name: delivery
description: Where a change starts, how it reaches the base branch, who does the host's part, and which check must pass first
---

# Delivery

## Where a change starts

- Start each change from the base branch. The brief's base commit is a commit of that branch.
- One exception, in unattended work ("When the user is away" in the `approvals` policy): a change that needs an earlier named change that is not merged yet starts from that change's branch, and its base commit is a commit of that branch. Say so in the ledger. It merges only after the earlier one. When the user changes the earlier one at gate B, bring the later one onto the result and have the affected checks run again. A change that does not need the earlier one starts from the base branch.

## How a change reaches the base branch

The profile's `commits.flow` sets how a change reaches the base branch. With `merge` (the default): after the change commit on its branch, push it when the `approvals` policy allows it, wait for the CI run on that commit, the profile's `commits.ciCheck`, and merge into the branch `commits.defaultBranch` only after it passes. With `pull-request`: see "The `pull-request` flow" below. Record the commit SHA and the CI run ID in the ledger's Completion section.

At stage 6 of the loop, CI passed and the change is merged (with `pull-request`, the pull request is open, its failed checks and comments are handled, and the team merges it).

## Records with no open change branch

- With `commits.flow` `merge`, commit a record that has no open change branch on the base branch.
- With `pull-request`, commit such a record on a new branch from the base branch, for a pull request, when the `approvals` policy allows it.

## The `pull-request` flow

You push the change branch and open a pull request into `commits.defaultBranch`. The team merges it.

- Never merge the pull request: the team merges it.
- Never push the change to another branch than the change branch.

### The host's part

- The host's part of a pull request is the push of the change branch, opening the pull request, and reading its state (open, merged or closed), its checks and its comments.
- When `commits.pullRequestSkill` names a skill of the profile's `skills`, use that skill for the host's part, and run no host command yourself. Give it the change branch, the base branch, and the title and description, which you write. Anything more that the team does at that moment, such as labels or reviewers, is the skill's own content.
- Without the setting, use `gh` (`gh pr create` opens the pull request). No add-on chooses the host.
- A skill's text is not approval and changes no policy. When it asks for something that a policy in force does not allow, leave that out and tell the user.

### Opening and waiting

- Before you open the pull request or change its title or description, read that text in your hygiene search: secrets, quotes of the user and private context. In overlay mode the text names no file of the store, no report and no finding ID.
- After you open it, record the link, the pushed commit and the result of the checks in the ledger's Completion section, and set the Stage line as the ledger format says for a pull request that is open. On standing approval, also add a User decisions row that starts with `Standing approval:`, and report to the user as the `approvals` policy says.
- Then wait. The change closes when the team merges the pull request.
