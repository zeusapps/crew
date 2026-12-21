## ADDED Requirements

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
