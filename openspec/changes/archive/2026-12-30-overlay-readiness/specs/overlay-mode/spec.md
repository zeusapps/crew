# Spec Delta

## MODIFIED Requirements

### Requirement: The overlay folder

In overlay mode, Crew SHALL keep everything of its own for one repository in an overlay folder, `~/agent-work/<name>/` by default: the profile, `profile.md`, the project's own add-ons in `addons/`, and an OpenSpec store with no Git, which holds the specs and the changes with their briefs, reports and ledgers. The team's repository SHALL NOT track any of these files.

#### Scenario: A change in overlay mode
- **WHEN** the PM plans and builds a change in a repository in overlay mode
- **THEN** the change folder, its brief, reports and ledger are in the overlay's store, and `git status` of the repository shows only implementation files

#### Scenario: An add-on from a new worktree
- **WHEN** the overlay holds a project add-on that is on, and the PM plans a change in a new worktree of the repository
- **THEN** the brief gives the absolute path of the add-on in the overlay, and the worktree holds no copy of it

### Requirement: The PM in overlay mode

When `git config --get crew.overlay` gives a folder, the PM SHALL read the profile and the project's own add-ons from that folder, pass `--store <crew.store>` to every OpenSpec command, and keep every Crew record in the store. Its commits to the repository SHALL hold only implementation files. When it creates a worktree, it SHALL run `crew overlay` in it before the first assignment.

#### Scenario: Planning in overlay mode
- **WHEN** the user asks the PM in a repository in overlay mode for a new change
- **THEN** the PM creates the change with `--store <id>`, writes the brief with absolute paths in the store, and writes nothing of Crew's in the repository

## ADDED Requirements

### Requirement: crew overlay stops for another OpenSpec version

`crew overlay` SHALL stop before it writes anything when the OpenSpec CLI is not installed, or when its version is not the pinned version. The message SHALL give the pinned version, the installed version when there is one, and the command that installs the pinned version.

#### Scenario: A newer OpenSpec
- **WHEN** the installed OpenSpec CLI is newer than Crew's pin
- **THEN** `crew overlay` writes nothing, and its message gives both versions and the install command for the pinned version

#### Scenario: No OpenSpec
- **WHEN** the `openspec` command is not installed
- **THEN** `crew overlay` writes nothing, and its message gives the install command for the pinned version
