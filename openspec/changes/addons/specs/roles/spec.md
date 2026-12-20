## MODIFIED Requirements

### Requirement: Crew ships four roles

Crew SHALL provide a PM role for the main session and three specialist roles: developer, QA and code analyzer. Crew SHALL also provide the bug hunter, an optional specialist role that only its add-on turns on. The specialist roles SHALL keep the responsibilities, ownership limits, checks and return block of Switchyard's roles as of commit `07aa7ec`, except where another requirement of this spec changes them.

#### Scenario: Role set in a session
- **WHEN** a user starts a session with Crew installed
- **THEN** the developer, QA, code-analyzer and bug-hunter roles are available as subagents, and the PM role is available to the main session

#### Scenario: Behavior kept from Switchyard
- **WHEN** a reviewer compares a Crew role with the Switchyard role it came from
- **THEN** every difference is a product name or project line moved to the profile, a rule moved to the role contract, or a QA heuristic from this spec

### Requirement: Roles name the active skill and the profile

The PM SHALL write a change brief for each change before the first assignment. The brief SHALL give the change root, the branch and base, the path of the project's profile, the name and path of the skill that started the work when there is one, the planning files to read, the review settings of the change, each add-on that is on with its path and readers, and the code area and permitted paths of each task group. Every specialist assignment SHALL name the brief and SHALL give only what the brief does not: the task or finding IDs, the review target, the reserved IDs and report paths, and any limits of that run. Crew's own roles carry the role contract in their instructions. An assignment to a project's role SHALL also give the path of the role contract.

#### Scenario: Apply started the work
- **WHEN** the user starts implementation with the OpenSpec apply skill and the PM assigns a developer
- **THEN** the change brief names that skill and the path of its instructions, and the assignment names the brief

#### Scenario: An assignment does not repeat the change
- **WHEN** the PM assigns a review of a task group
- **THEN** the assignment names the brief and gives the target, the reserved IDs and the report path, and it does not restate the proposal, the design or the profile

## ADDED Requirements

### Requirement: The bug hunter proves each break

The bug hunter SHALL look for how its target can break outside the agreed scenarios. Each finding SHALL give a concrete trigger: the input, state or failure, and the path through the code that reaches the break. A risk with no trigger SHALL be a note in the report, not a finding. Each finding SHALL suggest a prevention within the profile's "Scope of robustness". The bug hunter SHALL write its report with the bug hunt report template and SHALL use `BUG-` finding IDs. It MAY run disposable trials in a temporary folder outside the repository.

#### Scenario: A risk with no path
- **WHEN** the bug hunter suspects that a file could be locked by another program, and finds no path in the target that opens the file in a way that can fail
- **THEN** it records a note, not a finding
