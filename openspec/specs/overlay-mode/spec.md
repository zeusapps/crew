# overlay-mode Specification

## Purpose

Defines how Crew works in a team repository with nothing of its own committed: the overlay folder outside the repository, the `crew overlay` command that sets up each checkout, the hidden client files for Claude Code and Codex, and the PM's rules in overlay mode.

## Requirements

### Requirement: The overlay folder

In overlay mode, Crew SHALL keep everything of its own for one repository in an overlay folder, `~/agent-work/<name>/` by default: the profile, `profile.md`, the project's own add-ons in `addons/`, and an OpenSpec store with no Git, which holds the specs and the changes with their briefs, reports and ledgers. The team's repository SHALL NOT track any of these files.

#### Scenario: A change in overlay mode
- **WHEN** the PM plans and builds a change in a repository in overlay mode
- **THEN** the change folder, its brief, reports and ledger are in the overlay's store, and `git status` of the repository shows only implementation files

#### Scenario: An add-on from a new worktree
- **WHEN** the overlay holds a project add-on that is on, and the PM plans a change in a new worktree of the repository
- **THEN** the brief gives the absolute path of the add-on in the overlay, and the worktree holds no copy of it

### Requirement: crew overlay sets up a checkout

`crew overlay <checkout> [-Name <name>]` SHALL create the overlay folder, its profile from the template and its OpenSpec store when they are missing, and register the store with OpenSpec. It SHALL record the overlay folder and the store id in the repository's local Git configuration, as `crew.overlay` and `crew.store`. The default name SHALL be the folder name of the repository's main checkout.

#### Scenario: First run in a team repository
- **WHEN** the user runs `crew overlay` in a checkout of a repository with no overlay
- **THEN** the overlay folder holds a profile and a registered store, and `git config --get crew.overlay` in any worktree of that repository gives its path

#### Scenario: Run again
- **WHEN** `crew overlay` runs a second time in the same checkout
- **THEN** it keeps the existing profile and store unchanged, and says that the overlay exists

### Requirement: The client files of a checkout

`crew overlay` SHALL write the client files into the checkout it is given: `.claude/settings.local.json` with the output style `crew:PM` and the overlay folder in `permissions.additionalDirectories`, keeping the file's other settings; and `AGENTS.override.md` with the Crew PM line for Codex and the instruction to follow the repository's `AGENTS.md`. It SHALL add both paths to `.git/info/exclude` once.

#### Scenario: A new worktree
- **WHEN** the PM creates a worktree for a change and runs `crew overlay` in it
- **THEN** that worktree has both client files, and `git status` there shows no new file

#### Scenario: Existing local settings
- **WHEN** the checkout already has `.claude/settings.local.json` with other settings
- **THEN** `crew overlay` adds the output style and the folder, and keeps the other settings

### Requirement: OpenSpec skills in overlay mode

`crew overlay` SHALL generate the OpenSpec skills in the overlay's store with the pinned OpenSpec version, and copy Crew's workflow skills (`openspec-*`) into the checkout's `.claude/skills/` and `.agents/skills/`, hidden through `.git/info/exclude`. Running it again SHALL refresh the copies.

#### Scenario: Skills in a new worktree
- **WHEN** `crew overlay` runs in a new worktree
- **THEN** the worktree has the OpenSpec skills for both clients, and `git status` shows no new file

### Requirement: Nothing reaches the team's history

`crew overlay` SHALL NOT change a file that the repository tracks, the repository's `.gitignore`, or any commit. When a client file that it would write is tracked by the repository, it SHALL stop with an error and change nothing.

#### Scenario: A tracked AGENTS.override.md
- **WHEN** the repository tracks `AGENTS.override.md`
- **THEN** `crew overlay` reports an error, writes nothing, and says that overlay mode cannot use this file in this repository

### Requirement: The PM in overlay mode

When `git config --get crew.overlay` gives a folder, the PM SHALL read the profile and the project's own add-ons from that folder, pass `--store <crew.store>` to every OpenSpec command, and keep every Crew record in the store. Its commits to the repository SHALL hold only implementation files. When it creates a worktree, it SHALL run `crew overlay` in it before the first assignment.

#### Scenario: Planning in overlay mode
- **WHEN** the user asks the PM in a repository in overlay mode for a new change
- **THEN** the PM creates the change with `--store <id>`, writes the brief with absolute paths in the store, and writes nothing of Crew's in the repository

### Requirement: Codex in overlay mode

Codex SHALL become the PM through `AGENTS.override.md`, and the how-to SHALL say to start Codex with `--add-dir <overlay folder>`, so that its subagents can write the reports in the store. Codex reads `AGENTS.override.md` in place of `AGENTS.md` in the same folder, so the override SHALL tell the agent to read and follow `AGENTS.md`.

#### Scenario: A Codex session in a team repository
- **WHEN** the user starts Codex with `--add-dir` for the overlay folder in a checkout that `crew overlay` set up
- **THEN** the main agent acts as the PM before its first repository work, and follows the team's `AGENTS.md`

### Requirement: crew overlay stops for another OpenSpec version

`crew overlay` SHALL stop before it writes anything when the OpenSpec CLI is not installed, or when its version is not the pinned version. The message SHALL give the pinned version, the installed version when there is one, and the command that installs the pinned version.

#### Scenario: A newer OpenSpec
- **WHEN** the installed OpenSpec CLI is newer than Crew's pin
- **THEN** `crew overlay` writes nothing, and its message gives both versions and the install command for the pinned version

#### Scenario: No OpenSpec
- **WHEN** the `openspec` command is not installed
- **THEN** `crew overlay` writes nothing, and its message gives the install command for the pinned version
