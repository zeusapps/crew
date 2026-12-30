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

### Requirement: crew overlay turns off an agent of the user's own settings

`crew overlay` SHALL write `"agent": ""` into `.claude/settings.local.json` of the checkout when the user's own Claude Code settings file, `~/.claude/settings.json`, sets `agent` to a value that is not empty, and neither settings file of the repository has an `agent` key. It SHALL keep an `agent` value that the local file already has, SHALL NOT turn off an `agent` of the repository's `.claude/settings.json`, and SHALL say in its output which agent it turned off.

#### Scenario: A new worktree of a user with an agent
- **WHEN** the user's own settings file has `"agent": "lead"`, and `crew overlay` runs in a new worktree
- **THEN** the worktree's `.claude/settings.local.json` has `"agent": ""`, the output names `lead`, and `crew check` reports no `agent` warning there

#### Scenario: An agent that the local file already names
- **WHEN** the checkout's `.claude/settings.local.json` already has `"agent": "reviewer"`, and the user's own settings file names another agent
- **THEN** `crew overlay` keeps `"agent": "reviewer"` in the local file

#### Scenario: An agent of the repository's own settings
- **WHEN** the repository's `.claude/settings.json` has `"agent": "team-lead"`, and the user's own settings file names an agent too
- **THEN** `crew overlay` writes no `agent` key, and `crew check` still reports its warning for the repository's file

#### Scenario: A user with no agent
- **WHEN** the user's own settings file has no `agent` key, or has an empty value, or does not exist, or is not a JSON object
- **THEN** `crew overlay` writes no `agent` key

#### Scenario: Run again
- **WHEN** `crew overlay` runs a second time in a checkout where it wrote `"agent": ""`
- **THEN** the key stays as it is, and the other settings of the file are kept

### Requirement: crew overlay fills the base branch of a new profile

When `crew overlay` writes a new profile from the template, it SHALL set `commits.defaultBranch` in that profile to the repository's default branch, which it reads from `origin/HEAD` in the local repository, without a call to the remote. When the repository has no `origin/HEAD`, the value of the template SHALL stay, and the output SHALL say so. `crew overlay` SHALL NOT change a profile that exists.

#### Scenario: A repository that integrates on another branch
- **WHEN** `crew overlay` runs for the first time in a repository whose `origin/HEAD` is `develop`
- **THEN** the new profile has `"defaultBranch": "develop"`, and `crew check` reports no base branch warning

#### Scenario: A default branch with a slash in its name
- **WHEN** `crew overlay` runs for the first time in a repository whose `origin/HEAD` is `release/next`
- **THEN** the new profile has `"defaultBranch": "release/next"`

#### Scenario: A repository with no origin/HEAD
- **WHEN** `crew overlay` runs for the first time in a repository that has no remote, or whose remote has no `HEAD` in the local repository
- **THEN** the new profile keeps the base branch of the template, and the output says to check it

#### Scenario: A profile that exists
- **WHEN** `crew overlay` runs in a repository whose overlay already has a profile
- **THEN** the profile's text does not change, whatever its base branch is
