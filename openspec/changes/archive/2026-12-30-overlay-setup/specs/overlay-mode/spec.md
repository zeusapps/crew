# Spec Delta

## ADDED Requirements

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
