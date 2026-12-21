# crew-check Specification

## Purpose
Defines `crew check`, which reports where a repository breaks Crew's open-closed rules, so that a project's extensions stay inside them.

## Requirements

### Requirement: Check a repository

`crew check <repository>` SHALL read the repository and report each problem with its kind, the file, and what to do. It SHALL change no file. It SHALL exit with an error when it finds an error, and with success when it finds only warnings or nothing.

#### Scenario: A clean repository
- **WHEN** the repository has a valid profile, registered extensions and no shadowed names
- **THEN** the check reports no problem and exits with success

#### Scenario: Read-only
- **WHEN** the check runs
- **THEN** `git status` of the repository is the same before and after

### Requirement: Kinds of problems

The check SHALL report these problems:
- an error for a project role, skill, template or add-on whose name a Crew one already uses, or that uses the `crew` prefix;
- an error for a role in the project's agent folders that the profile does not register;
- an error for a profile setting that Crew does not define;
- an error for a missing profile, or a profile without a required section;
- a warning when OpenSpec versions differ or skills are missing (see `openspec-versions`).

#### Scenario: Shadowed name
- **WHEN** a project has `.claude/agents/developer.md` or `.codex/agents/crew-qa.toml`
- **THEN** the check reports an error for that file

#### Scenario: Switchyard before the pilot
- **WHEN** the check runs on Switchyard as it is at commit `07aa7ec`
- **THEN** it reports Switchyard's own developer, QA and code-analyzer files, its three report and ledger templates, and the missing profile, which is expected until the pilot step

#### Scenario: An add-on that no folder holds
- **WHEN** the profile lists `"addons": ["nightly"]` and there is no `nightly` add-on in the kit or in `.agents/addons/`
- **THEN** the check reports an error that names `nightly`

#### Scenario: A reviewer that is off
- **WHEN** `review.final` names `bug-hunter` and `addons` does not list `bug-hunter`
- **THEN** the check reports an error that says to turn the add-on on or remove the role

#### Scenario: A new Crew add-on
- **WHEN** the kit gets a new folder under `addons/`
- **THEN** the check treats its name as a Crew add-on name with no change to the script

### Requirement: Ledgers that need migration

`crew check` SHALL report a warning for each open change, a folder under `openspec/changes/` other than `archive/`, whose `reports/` folder holds files and whose `reports/ledger.md` is missing or not current (see the `ledger` capability). The warning SHALL name the change folder and the `crew migrate` command to run. It SHALL not look at archived changes.

#### Scenario: An open change with an older ledger
- **WHEN** a repository has `openspec/changes/stage-and-commit/reports/findings.md` and no `reports/ledger.md` in that change
- **THEN** the check reports a warning for that change with the `crew migrate` command, and exits with success if there are no errors

#### Scenario: A current ledger
- **WHEN** every open change has a current `reports/ledger.md`, or has no reports yet
- **THEN** the check reports no ledger problem

#### Scenario: Archived changes
- **WHEN** a change under `openspec/changes/archive/` has only `reports/findings.md`
- **THEN** the check reports nothing for it

### Requirement: Add-on problems

The check SHALL report an error for an add-on in the `addons` setting that neither the kit nor `.agents/addons/` holds; for an `addon.md` whose front matter is missing a key, has an unknown key or has a `name` that is not its folder name; and for an add-on that is on whose `section` is not a heading of the profile. It SHALL take the names of Crew's add-ons from the kit's `addons/` folder.

#### Scenario: An add-on without its name key
- **WHEN** a project's `.agents/addons/notes/addon.md` has no `name` in its front matter
- **THEN** the check reports an error that names the missing key

### Requirement: Review setting problems

The check SHALL report an error for a role in `review.groups` or `review.final` that is not QA, the code analyzer, the role of an add-on that is on, or a registered role; for a `review.final` that does not name `qa`; for a `review.fixRounds` that is not a whole number from 1 to 5; and for a `review` or `commits` value that is not one object.

#### Scenario: Fix rounds out of range
- **WHEN** a profile sets `review.fixRounds` to 6
- **THEN** the check reports an error that gives the allowed range

### Requirement: Model setting problems

The check SHALL report an error for a `models` value that is not one object; a key that is not `overrides` and not a role that the setting may name; a role value that is not a model name or an object with `model` and an optional `effort`; an unknown model or effort; and an `overrides` value other than `ask` and `never`.

#### Scenario: An unknown model
- **WHEN** a profile sets `"models": { "qa": "gpt-6" }`
- **THEN** the check reports an error that names the value and the allowed models

#### Scenario: The removed value
- **WHEN** a profile sets `"overrides": "allowed"`
- **THEN** the check reports an error that names `ask` and `never`

#### Scenario: A role that is not on
- **WHEN** a profile names `bug-hunter` in `models` and the `bug-hunter` add-on is off
- **THEN** the check reports an error that says the role is not on

### Requirement: Base branch problems

`crew check` SHALL report a warning when the repository is a Git repository and `commits.defaultBranch` names a branch that is neither a local branch nor a branch of `origin`. It SHALL read the branches without changing the repository.

#### Scenario: A branch name with a typing error
- **WHEN** the profile sets `"defaultBranch": "devlop"` and the repository has only `main` and `develop`
- **THEN** the check reports a warning that names `devlop`, and exits with success if there are no errors

#### Scenario: A folder that is not a Git repository
- **WHEN** the check runs on a folder that Git does not track
- **THEN** it reports no base branch problem

### Requirement: Stage line problems

`crew check` SHALL report a warning for each open change whose current ledger has a Stage line that does not start as the `ledger` capability says. It SHALL not look at archived changes.

#### Scenario: A Stage line with no stage
- **WHEN** an open change's ledger has `- Stage: Closed; merged into main`
- **THEN** the check reports a warning for that change that shows the expected start

#### Scenario: A Stage line with its stage
- **WHEN** an open change's ledger has `- Stage: 3. Review of group 2 (QA 3 running)`
- **THEN** the check reports no Stage problem for it

### Requirement: Check in overlay mode

When the repository's Git configuration has `crew.overlay`, `crew check` SHALL read the profile from the overlay folder and the open changes from the overlay's store, and run the same checks on them. It SHALL report an error for each Crew file that the repository tracks (`.agents/profile.md`, `.claude/settings.local.json`, `AGENTS.override.md`, an `openspec/` folder), and a warning for a missing client file or a missing line in `.git/info/exclude`.

#### Scenario: A clean overlay
- **WHEN** a checkout was set up with `crew overlay` and the overlay's profile is valid
- **THEN** the check reports no problem and exits with success

#### Scenario: A tracked Crew file
- **WHEN** a repository in overlay mode tracks `.agents/profile.md`
- **THEN** the check reports an error for that file

#### Scenario: A worktree that was not set up
- **WHEN** a worktree of a repository in overlay mode has no `.claude/settings.local.json`
- **THEN** the check reports a warning that says to run `crew overlay` in that worktree

### Requirement: Commit flow problems

`crew check` SHALL report an error when `commits.flow` is a value other than `merge` or `pull-request`.

#### Scenario: A typing error
- **WHEN** the profile has `"flow": "pullrequest"`
- **THEN** the check reports an error that lists the allowed values
