# roles Specification

## Purpose
Defines Crew's roles and the rules every role follows, so that one set of instructions serves every project that installs Crew.

## Requirements

### Requirement: Crew ships four roles

Crew SHALL provide a PM role for the main session and three specialist roles: developer, QA and code analyzer. The specialist roles SHALL keep the responsibilities, ownership limits, checks and return block of Switchyard's roles as of commit `07aa7ec`, except where another requirement of this spec changes them.

#### Scenario: Role set in a session
- **WHEN** a user starts a session with Crew installed
- **THEN** the developer, QA and code-analyzer roles are available as subagents, and the PM role is available to the main session

#### Scenario: Behavior kept from Switchyard
- **WHEN** a reviewer compares a Crew role with the Switchyard role it came from
- **THEN** every difference is a product name or project line moved to the profile, a rule moved to the role contract, or a QA heuristic from this spec

### Requirement: Roles contain no project facts

Crew's role, workflow and template files SHALL NOT name a product, repository, command, path or platform of any one project. They SHALL refer to the project's profile for these facts.

#### Scenario: No product names
- **WHEN** a search runs over `roles/` and `templates/` for "Switchyard", "WorkLog", "Bell Tower", `dotnet`, `npm` and `ui/`
- **THEN** it finds no match

### Requirement: One role contract for every role

Crew SHALL keep the rules that every specialist follows in one role contract: write only the assigned paths; never commit, push, create or switch branches, rewrite history or start other agents; record the target identity before and after a review; use the reserved finding IDs; follow committable content hygiene; end with the fixed return block. Each specialist role SHALL refer to the contract and SHALL NOT restate it. The contract SHALL apply equally to roles that a project adds.

#### Scenario: A rule changes once
- **WHEN** a contract rule changes
- **THEN** only the contract file changes, and every role follows the new rule

#### Scenario: A project's role gets the contract
- **WHEN** the PM assigns work to a role that a project registered in its profile
- **THEN** the assignment gives the path of the role contract

### Requirement: QA checks the heuristic defects

Crew's QA role SHALL check, for user-facing or persisted behavior in its target, the defects that a review of each requirement misses: time passes, state grows, input focus, scope filters, residue, and errors, invalid input, parsers and environment. The QA report SHALL mark each heuristic as passed, failed, not performed or not applicable, with a reason.

#### Scenario: Heuristics in a milestone report
- **WHEN** QA reviews a milestone that changes user-facing behavior
- **THEN** its report has one row for each heuristic, each with a result and a reason

#### Scenario: Light review
- **WHEN** QA does a light review of documentation or configuration only
- **THEN** it marks the heuristics not applicable, with that reason

### Requirement: Roles name the active skill and the profile

The PM SHALL give every specialist assignment the path of the project's profile, and the name and path of the skill that started the work, when there is one. Crew's own roles carry the role contract in their instructions. An assignment to a project's role SHALL also give the path of the role contract.

#### Scenario: Apply started the work
- **WHEN** the user starts implementation with the OpenSpec apply skill and the PM assigns a developer
- **THEN** the assignment names that skill and the path of its instructions
