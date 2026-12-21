# Proposal

## Why

Step 6 of the [roadmap](../../../docs/roadmap.md): Crew in a team repository. Today Crew commits its files in the repository: the profile, the OpenSpec changes with their briefs, reports and ledgers, the PM's client settings and a line in `AGENTS.md`. That is right for the user's own repositories and wrong for a team's: it puts one person's workflow into everyone's history. At work, the user hides such folders with Git ignore rules today, and asked for a proper way (2026-12-21).

The user's answers of 2026-12-21: at work, OpenSpec is only theirs, and the team does not use it; changes reach `develop` by pull requests, which the team merges; the change records stay plain files on disk, with no Git history of their own; Claude Code is the client at work, and Codex support is welcome. Almost every change at work runs in its own worktree.

## What Changes

- **The overlay folder.** `~/agent-work/<name>/` holds everything of Crew's for one team repository: the profile and an OpenSpec store (a standalone OpenSpec root that OpenSpec 2.4 registers on the machine), created with no Git. The changes, briefs, reports and ledgers live in the store.
- **`crew overlay <checkout>`**, a new command. It creates the overlay folder and the store when they are missing, records the folder and the store in the repository's local Git configuration (never committed, shared by all worktrees), writes the client files of the checkout, and hides them through `.git/info/exclude` (never committed, and the team's `.gitignore` stays as it is). It is safe to run again, and the PM runs it in each new worktree.
- **Client files of a checkout.** Claude Code: `.claude/settings.local.json` with the PM output style and the overlay folder as an additional directory. Codex: `AGENTS.override.md` with the Crew PM line and an instruction to follow the repository's `AGENTS.md`. Codex is started with `--add-dir` for the overlay folder.
- **The PM in overlay mode** finds the overlay from the Git configuration, reads the profile there, passes `--store <id>` to every OpenSpec command, keeps every Crew record in the store, and commits only the implementation files to the team's repository.
- **Pull requests.** A new key `commits.flow`: `merge` (the default, as today) or `pull-request`. With `pull-request`, the PM pushes the change branch at gate B and opens a pull request into `commits.defaultBranch`; the team merges it, and the PM never merges. The change closes when the pull request is merged.
- **`crew check` in overlay mode** reads the profile and the changes from the overlay, and reports a Crew file that the team's repository tracks, a missing exclude line, and a missing client file.
- **Documents:** the how-to gets an "Overlay mode" section; the profile template gets `commits.flow`.

## Capabilities

### New Capabilities

- `overlay-mode`: the overlay folder, `crew overlay`, the client files, and the PM's rules in overlay mode.

### Modified Capabilities

- `profile`: the `commits.flow` key.
- `crew-check`: overlay checks, and `commits.flow` values.
- `roles`: the check that the base has the profile does not apply in overlay mode.

## Non-goals

- Rolling Crew out to Switchyard and WorkLog (step 7).
- A Git history, a backup or a sync of the overlay folder: the user keeps it as plain files (2026-12-21).
- Team rules for commit messages as a setting. A project writes them in its profile's "Safety" section.
- A team that uses OpenSpec in its own repository. Today no work repository does; a later change can support it.
- Moving a personal repository from its committed files to overlay mode.

## Impact

- `scripts/crew.ps1`, `tests/` (a new `Overlay.Tests.ps1`, and `Check.Tests.ps1`), `roles/workflow.md`, `roles/pm.md`, `templates/profile.md`, `templates/brief.md`, `docs/how-to.md`, `README.md`, the generated copies, and `docs/roadmap.md`.
- On the machine: `~/agent-work/`, OpenSpec's store registry, and per team repository its `.git/config` and `.git/info/exclude`. Tests use temporary folders and a temporary OpenSpec configuration (`XDG_CONFIG_HOME`).
