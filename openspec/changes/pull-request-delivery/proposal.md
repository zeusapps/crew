# Proposal

## Why

Step 6 of the [roadmap](../../../docs/roadmap.md) gave Crew the `pull-request` flow for a team repository. A read of Crew against one team repository on 2026-12-30 found three gaps in it. Nobody has run a pull request under Crew yet, so each gap comes from reading.

- **The base holds a list of hosts.** With the `pull-request` flow, the workflow tells the PM to open the pull request with `gh pr create`, or with `az repos pr create` when the Azure add-on is on. Another host has no path. An add-on cannot give one, because it would contradict a rule of the base. The `az` rule also ties the host of the code to an add-on that is about cloud resources.
- **Gate B always stops before the pull request.** In a team flow, the pull request is the place where the user and the team review the code. A stop before it reviews the same code twice. The user decided on 2026-12-30 that a project may replace this stop through a setting. The form was open.
- **A comment on an open pull request has no path.** The workflow knows only a red CI run. In a team repository, most of the work after the push comes from comments.

This change delivers the team commit rules of step 6, "Overlay mode". It changes one shared decision of the roadmap, "Base, settings and add-ons": the stop of gate B before a pull request becomes a default that a setting can replace.

## What Changes

- **A project skill for the pull request.** `commits.pullRequestSkill` names a registered skill. The PM uses it for the host's part of a pull request: the push of the change branch, opening the pull request, and reading its state, its checks and its comments. Without the setting, the PM uses `gh`, as today.
- **`az repos` leaves the base.** A project on another host names a skill. The Azure add-on no longer chooses the host.
- **Limits that a skill cannot widen.** The PM never merges or approves a pull request, never pushes the change to another branch, and never changes an implementation file itself. Without the user's word, it never forces a push and never writes a comment in the user's name.
- **Standing approval for the pull request.** `commits.pullRequestApproval` is `ask` (the default) or `standing`. With `standing`, the PM pushes the change branch and opens the pull request without the stop of gate B, when the change meets a fixed list of conditions. The user's review of the result is then in the pull request. Gate A does not change.
- **Comments on an open pull request are findings.** The PM reads them when it resumes the change. A comment that asks for a change gets a `PR-` ID. The developer fixes it and QA rechecks it. The PM never answers a comment in the user's place.
- **The pull request's text is read before it is opened.** In overlay mode it names no file of the store and no finding ID.
- **The roadmap's shared decision** says what stays in the base and what the new setting replaces.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `profile`: the commit flow names the approval setting; new requirements for the pull request skill, its limits, standing approval, and its conditions.
- `roles`: comments on an open pull request are findings; the PM reads the pull request's text before it opens it; the check of a commit applies before every push.
- `crew-check`: problems of the two new `commits` entries.

## Non-goals

- A skill for the work after the merge. An add-on for the PM already adds a step there, so no second setting is built.
- A flow that a project defines step by step. Only the two entries above are settings.
- A setting for a draft pull request. A project's skill may open a draft.
- Standing approval for the `merge` flow, for a merge, an archive or a release.
- Answers to comments by the PM, and any merge or approval by the PM.
- Support in Crew for a host other than through `gh` or a project's skill.
- A review of another person's pull request.
- The later steps of the roadmap: the trial in a team repository, which is the rest of step 6, and the roll-out of step 7.

## Impact

- `scripts/crew.ps1` and `tests/Check.Tests.ps1`.
- `roles/workflow.md`, `roles/pm.md`, `templates/profile.md`, `docs/ledger.md`, and the generated copies in `plugin/` and `codex/`.
- `docs/how-to.md` and `docs/roadmap.md`.
- A profile with the Azure add-on on, the `pull-request` flow and no skill now gets `gh` in place of `az repos`. No repository is known to be in that state.
- A profile without the new entries behaves as before.
