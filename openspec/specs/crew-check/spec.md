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

The check SHALL report an error for an add-on in the `addons` setting that neither the kit nor the project's add-on folder holds; for an `addon.md` whose front matter is missing a key, has an unknown key or has a `name` that is not its folder name; and for an add-on that is on whose `section` is not a heading of the profile. It SHALL take the names of Crew's add-ons from the kit's `addons/` folder.

#### Scenario: An add-on without its name key
- **WHEN** a project's `.agents/addons/notes/addon.md` has no `name` in its front matter
- **THEN** the check reports an error that names the missing key

#### Scenario: A wrong name in an overlay add-on
- **WHEN** a repository is in overlay mode and `<overlay>/addons/notes/addon.md` has the `name` `note` in its front matter
- **THEN** the check reports an error that names the file by its absolute path

### Requirement: Review setting problems

The check SHALL report an error for a role in `review.groups` or `review.final` that is not QA, the code analyzer, the role of an add-on that is on, or a registered role; for a `review.final` that does not name `qa`; for a `review.fixRounds` that is not a whole number from 1 to 5; for a `review.suggestions` that is not `defer` or `fix-small`; and for a `review` or `commits` value that is not one object.

#### Scenario: Fix rounds out of range
- **WHEN** a profile sets `review.fixRounds` to 6
- **THEN** the check reports an error that gives the allowed range

#### Scenario: An unknown suggestions value
- **WHEN** a profile sets `"review": { "suggestions": "fix-all" }`
- **THEN** the check reports an error that lists `defer` and `fix-small`

#### Scenario: A known suggestions value
- **WHEN** a profile sets `"review": { "suggestions": "fix-small" }`
- **THEN** the check reports no problem for the entry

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
- **WHEN** a checkout was set up with `crew overlay` and the overlay's profile is filled and valid
- **THEN** the check reports no problem and exits with success

#### Scenario: A tracked Crew file
- **WHEN** a repository in overlay mode tracks `.agents/profile.md`
- **THEN** the check reports an error for that file

#### Scenario: A worktree that was not set up
- **WHEN** a worktree of a repository in overlay mode has no `.claude/settings.local.json`
- **THEN** the check reports a warning that says to run `crew overlay` in that worktree

### Requirement: Commit flow problems

`crew check` SHALL report an error when `commits.flow` is a value other than `merge` or `pull-request`. It SHALL report an error when `commits.pullRequestSkill` is not the name of a skill that the profile registers, when `commits.pullRequestApproval` is a value other than `ask` or `standing`, and when either of them is set while `commits.flow` is not `pull-request`.

#### Scenario: A typing error
- **WHEN** the profile has `"flow": "pullrequest"`
- **THEN** the check reports an error that lists the allowed values

#### Scenario: A skill that is not registered
- **WHEN** the profile has `"pullRequestSkill": "team-pr"` and its `skills` list has no `team-pr`
- **THEN** the check reports an error that says to register the skill or remove the entry

#### Scenario: Standing approval with the merge flow
- **WHEN** the profile has `"pullRequestApproval": "standing"` and no `flow`, or the flow `merge`
- **THEN** the check reports an error that says the entry needs the `pull-request` flow

#### Scenario: An unknown approval value
- **WHEN** the profile has `"pullRequestApproval": "always"`
- **THEN** the check reports an error that lists `ask` and `standing`

#### Scenario: Both entries with the pull-request flow
- **WHEN** the profile has the `pull-request` flow, a registered `pullRequestSkill` and `"pullRequestApproval": "standing"`
- **THEN** the check reports no problem for them

### Requirement: Add-ons in overlay mode

In overlay mode, `crew check` SHALL take the project's add-ons from the `addons/` folder of the overlay, and SHALL apply the rules on names and front matter to them unchanged. It SHALL report an error when the checked checkout has an `.agents/addons/` folder, tracked or not, and the message SHALL say to move its add-ons to the overlay. Without an overlay, it SHALL take the project's add-ons from `.agents/addons/`.

#### Scenario: An add-on in the overlay
- **WHEN** the overlay's profile lists `notes` in `addons`, and `<overlay>/addons/notes/addon.md` has valid front matter
- **THEN** the check reports no problem for the add-on

#### Scenario: An add-on left in the checkout
- **WHEN** a checkout of a repository in overlay mode has `.agents/addons/notes/addon.md`
- **THEN** the check reports an error for `.agents/addons` that says to move the add-on to the overlay's `addons/` folder

#### Scenario: A Crew name in the overlay
- **WHEN** the overlay holds `addons/azure/addon.md`
- **THEN** the check reports an error for it, because `azure` is the name of a Crew add-on

#### Scenario: A repository without an overlay
- **WHEN** a repository with no `crew.overlay` has `.agents/addons/notes/addon.md` with valid front matter and lists `notes` in `addons`
- **THEN** the check reports no problem for the add-on

### Requirement: A profile that is still the template

`crew check` SHALL report a warning when the profile has the same text as the kit's profile template, with line endings, trailing spaces and the value of `commits.defaultBranch` left out. The warning SHALL say to fill every section. The rule SHALL apply with and without an overlay.

#### Scenario: A new overlay
- **WHEN** `crew overlay` wrote the profile from the template and nobody changed it
- **THEN** the check reports a warning that says to fill the profile, and exits with success if there are no errors

#### Scenario: A profile with its own text
- **WHEN** the profile differs from the template in any section
- **THEN** the check reports no template warning

#### Scenario: A new profile with a filled base branch
- **WHEN** `crew overlay` wrote the profile from the template with `"defaultBranch": "develop"`, and nobody changed anything else
- **THEN** the check reports the template warning

### Requirement: A settings file that sets agent

`crew check` SHALL report a warning when a Claude Code settings file that applies to the checked repository sets `agent` to a value that is not empty. It SHALL read `.claude/settings.local.json` and `.claude/settings.json` in the repository and then the user's `~/.claude/settings.json`, and the first file that has the key SHALL decide. The warning SHALL name the file and the agent, and SHALL say that the main session may then not be the PM.

#### Scenario: The user's settings name an agent
- **WHEN** `~/.claude/settings.json` has `"agent": "lead"` and neither settings file of the repository has the key
- **THEN** the check reports one warning that names that file and `lead`

#### Scenario: A local file with an empty value
- **WHEN** `.claude/settings.local.json` in the repository has `"agent": ""` and the user's file names an agent
- **THEN** the check reports no `agent` warning

#### Scenario: No file has the key
- **WHEN** none of the three files has the key `agent`
- **THEN** the check reports no `agent` warning

#### Scenario: A settings file that is not JSON
- **WHEN** one of the three files does not parse as a JSON object
- **THEN** the check goes on to the next file and does not stop

### Requirement: Policy problems

The check SHALL report these problems of the `policies` setting and the project's policy files: an error for a setting that is not a list of names; an error for a name that is not one of Crew's policies; an error for a listed policy whose file is missing, or whose front matter lacks `name` or `description`, or gives another `name` than the file's; and a warning for a policy file that the profile does not list.

#### Scenario: A name that Crew does not define
- **WHEN** a profile lists `"policies": ["reviews"]`
- **THEN** the check reports an error that names `reviews` and lists Crew's policies

#### Scenario: A listed policy with no file
- **WHEN** a profile lists `"policies": ["feedback"]` and the project has no `policies/feedback.md` beside the profile
- **THEN** the check reports an error that names the missing file

#### Scenario: A policy file with a wrong name in its front matter
- **WHEN** the project's `policies/feedback.md` has `name: comments` in its front matter
- **THEN** the check reports an error for that file

#### Scenario: A policy file that is not in use
- **WHEN** the project has `policies/close.md` beside the profile and the profile does not list `close`
- **THEN** the check reports a warning that says that the file is not in use, and how to turn it on

#### Scenario: A valid policy
- **WHEN** a profile lists `feedback` and the project's `policies/feedback.md` has `name: feedback` and a description
- **THEN** the check reports no problem for the policy

### Requirement: Settings of a replaced policy

The check SHALL report a warning for a setting that has no effect because the project replaces its policy and the project's file does not name the setting. The settings and their policies SHALL be: `review.groups` and `review.final` for `team`; `review.fixRounds` and `review.suggestions` for `triage`; `commits.pullRequestApproval` for `approvals`; `commits.flow`, `commits.ciCheck` and `commits.pullRequestSkill` for `delivery`.

#### Scenario: A setting that the project's file does not name
- **WHEN** a profile lists `triage` in `policies` and sets `review.suggestions`, and the project's `triage` file does not hold the text `review.suggestions`
- **THEN** the check reports a warning that says that the setting has no effect

#### Scenario: A setting that the project's file names
- **WHEN** a profile lists `delivery` in `policies` and sets `commits.flow`, and the project's `delivery` file holds the text `commits.flow`
- **THEN** the check reports no warning for the setting

### Requirement: Value checks follow the default policy

The check SHALL apply Crew's check of a setting's value only while Crew's default of that setting's policy is in force, and a check that joins two settings only while both policies are Crew's defaults. Under a replaced policy it SHALL still report a `review.groups` or `review.final` entry that is not a list, and an unknown key.

#### Scenario: A value that Crew's default would refuse
- **WHEN** a profile lists `triage` in `policies`, the project's `triage` file names `review.fixRounds`, and the profile sets `review.fixRounds` to 0
- **THEN** the check reports no error for the value

#### Scenario: Standing approval under a project's own delivery policy
- **WHEN** a profile lists `delivery` in `policies` and sets `commits.pullRequestApproval` to `standing` with no `commits.flow`
- **THEN** the check reports no error that asks for the `pull-request` flow

#### Scenario: No replaced policy
- **WHEN** a profile lists no policy and sets `review.fixRounds` to 0
- **THEN** the check reports the error for the value

### Requirement: Policies in overlay mode

In overlay mode, `crew check` SHALL take the project's policy files from the `policies/` folder of the overlay. It SHALL report an error when the checked checkout has an `.agents/policies/` folder, tracked or not, and the message SHALL say to move its files to the overlay. Without an overlay, it SHALL take the project's policy files from `.agents/policies/`.

#### Scenario: A policy in the overlay
- **WHEN** the overlay's profile lists `feedback` in `policies`, and `<overlay>/policies/feedback.md` has valid front matter
- **THEN** the check reports no problem for the policy

#### Scenario: A policy left in the checkout
- **WHEN** a checkout of a repository in overlay mode has `.agents/policies/feedback.md`
- **THEN** the check reports an error for `.agents/policies` that says to move the file to the overlay's `policies/` folder

#### Scenario: A repository without an overlay
- **WHEN** a repository with no `crew.overlay` lists `feedback` in `policies` and has `.agents/policies/feedback.md` with valid front matter
- **THEN** the check reports no problem for the policy
