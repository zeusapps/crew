## ADDED Requirements

### Requirement: Azure output stays out of the repository

No agent SHALL run an `az` command that prints secrets unless the user asks for that command. Raw `az` output SHALL stay in a temporary folder outside the repository, and a committed file SHALL quote only a short excerpt with no secrets and no personal data.

#### Scenario: A reviewer needs an app's settings
- **WHEN** QA needs the settings of an app in scope to explain a failure
- **THEN** it reads the setting names without their values, keeps the raw output outside the repository, and quotes only the names it needs in its report


## MODIFIED Requirements

### Requirement: The Azure add-on

Crew SHALL ship the add-on `azure`, which needs the profile section "Azure". That section SHALL name the subscriptions and resource groups in scope and the roles that may run `az`. Only those roles SHALL run `az`, and only in that scope. A command that creates, changes, restarts or deletes a resource SHALL need the user's approval: a specialist SHALL return the need to the PM and SHALL NOT run it.

#### Scenario: QA needs to restart an app
- **WHEN** QA, allowed to run `az`, finds that a trial needs a restart of an app in scope
- **THEN** QA does not restart it, and returns the need to the PM, who asks the user

#### Scenario: Azure on without its section
- **WHEN** the profile lists `azure` in `addons` and has no "Azure" section
- **THEN** `crew check` reports an error that names the missing section
