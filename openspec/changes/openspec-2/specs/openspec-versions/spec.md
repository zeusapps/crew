## ADDED Requirements

### Requirement: Crew's workflow skills are present

Crew's workflow SHALL use the OpenSpec skills `openspec-explore`, `openspec-propose`, `openspec-apply-change`, `openspec-verify-change`, `openspec-archive-change` and `openspec-update-change`. `crew check` SHALL warn for each of them that a repository with OpenSpec skills lacks, and SHALL name the OpenSpec profile setting. Other OpenSpec skills, such as the `openspec` router, SHALL NOT count as project skills in the name checks.

#### Scenario: A repository on the core profile
- **WHEN** a repository's OpenSpec skills were installed with the core profile and have no `openspec-verify-change`
- **THEN** `crew check` reports a warning that names `openspec-verify-change` and the profile setting to change

#### Scenario: The router skill
- **WHEN** a repository has the OpenSpec skill `openspec` next to the `openspec-*` skills
- **THEN** `crew check` reports no name problem for it

### Requirement: OpenSpec skills stay in the project

Each repository that uses Crew SHALL keep its OpenSpec skills in the project, with `skillsScope: project` in `openspec/config.yaml`, and SHALL NOT rely on global OpenSpec skills. `crew check` SHALL warn when a repository has OpenSpec skills and its config does not say `skillsScope: project`.

#### Scenario: A repository without the scope line
- **WHEN** a repository has OpenSpec skills and its `openspec/config.yaml` has no `skillsScope: project`
- **THEN** `crew check` reports a warning that says to add the line

## MODIFIED Requirements

### Requirement: Pinned OpenSpec version

Crew SHALL record the OpenSpec version it is tested with in one file. The pin SHALL be 2.4.1, adopted on 2026-12-20.

#### Scenario: Read the pin
- **WHEN** a person or a script needs Crew's OpenSpec version
- **THEN** it reads one file that holds only the version

### Requirement: Upgrade procedure

Crew SHALL document how to adopt a new OpenSpec version: read the release notes; adopt it in Crew first as its own change; update the CLI, preview the OpenSpec update with `--dry-run`, then run it in Crew; examine the changed skills that Crew's workflow uses; change Crew's rules where needed; move the pin; then update each repository with its own commit and a clean `crew check`.

#### Scenario: A new major version
- **WHEN** OpenSpec releases a new major version
- **THEN** the procedure says to adopt it in Crew first, and no repository moves before Crew's pin moves
