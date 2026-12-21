## ADDED Requirements

### Requirement: The commit flow

`commits.flow` SHALL say how a change reaches `commits.defaultBranch`: `merge`, the default, where the PM merges after the CI run passes and the user approves; or `pull-request`, where the PM pushes the change branch and opens a pull request into `commits.defaultBranch` at gate B, and never merges. With `pull-request`, the change SHALL close when the pull request is merged.

#### Scenario: A team repository with pull requests
- **WHEN** the profile has `"commits": { "defaultBranch": "develop", "flow": "pull-request" }` and the user approves gate B
- **THEN** the PM pushes the change branch and opens a pull request into `develop`, and does not merge it

#### Scenario: Waiting for the team
- **WHEN** the pull request is still open
- **THEN** the ledger's Stage line says that the change waits for the pull request, and the PM archives the change only after it is merged and the user approves the archive
