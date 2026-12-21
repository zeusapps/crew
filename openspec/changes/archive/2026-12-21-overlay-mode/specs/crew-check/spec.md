## ADDED Requirements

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
