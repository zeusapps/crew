# Proposal

## Why

`crew overlay` leaves two edits by hand in each new checkout of a team repository. The session that read Crew against one team repository reported both on 2026-12-30, after it judged the three changes of that day.

- A user who has set `agent` in their own Claude Code settings gets a main session that is not the PM. `crew check` warns, and the how-to says to add `"agent": ""` to the local settings of the checkout. With a worktree for almost every change, that is one edit for each worktree.
- A new profile says that the base branch is `main`. A repository that integrates on another branch gets a warning from `crew check` until the user edits the profile.

This is a small change for step 6, "Overlay mode", of the [roadmap](../../../docs/roadmap.md). The roadmap lists the second item as a small change since the reviews of `overlay-mode`.

## What Changes

- **`crew overlay` turns off an `agent` of the user's own settings for the checkout.** When the user's Claude Code settings file sets `agent` to a value that is not empty, and neither settings file of the repository has an `agent` key, the command writes `"agent": ""` into the checkout's `.claude/settings.local.json`. A value that is already in the local file stays, and so does an `agent` of the repository's own settings file. The command says what it did.
- **`crew overlay` fills the base branch of a new profile.** When it writes a new profile from the template, it sets `commits.defaultBranch` to the repository's default branch, read from `origin/HEAD` in the local repository, with no call to the remote. When Git does not know that branch, the value stays `main`, and the command says so. An existing profile never changes.
- **The template warning still works.** `crew check` leaves the value of `commits.defaultBranch` out of its comparison with the template, so an unfilled profile with a filled base branch still gets the warning.
- **The how-to** keeps the edit by hand only for the cases that the command does not cover, and records what was tried: on Claude Code 2.1.358 for Windows, an empty `agent` in the local settings of the checkout overrides an `agent` of the user's own settings file.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `overlay-mode`: two new requirements, for the `agent` setting and for the base branch of a new profile.
- `crew-check`: the comparison with the template leaves the base branch out.

## Non-goals

- An `agent` that the repository's own tracked settings file sets. That is the team's choice; `crew check` keeps its warning, and the user decides.
- A change to a profile that exists, also when its base branch is wrong.
- Other keys of the profile or of the settings file.
- Codex. It has no such setting, and its line in `AGENTS.override.md` already makes the main agent the PM.
- The split of Crew's rules into a core and policies. That is the change `core-and-policies`.
- The later steps of the roadmap: the trial in a team repository (step 6) and the roll-out (step 7).

## Impact

- `scripts/crew.ps1`, `tests/Overlay.Tests.ps1`, `tests/Check.Tests.ps1`, and the generated copies of the script.
- `docs/how-to.md` and `docs/roadmap.md`.
- A user with no `agent` in their own settings sees no change. A repository whose default branch is `main` sees no change.
