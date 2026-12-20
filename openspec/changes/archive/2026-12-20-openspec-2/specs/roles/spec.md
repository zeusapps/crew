## ADDED Requirements

### Requirement: Assignments name the brief

Every specialist assignment SHALL name the brief and SHALL give only what the brief does not: the task or finding IDs, the review target, the reserved IDs and report paths, and any limits of that run. Crew's own roles carry the role contract in their instructions. An assignment to a project's role SHALL also give the path of the role contract.

#### Scenario: An assignment to a project role
- **WHEN** the PM assigns a review to a role that the profile registers
- **THEN** the assignment names the brief and gives the path of the role contract

### Requirement: Written records use plain words

Hand-backs, reports, the ledger, OpenSpec artifacts and commit messages SHALL follow the core rules of ASD-STE100 Simplified Technical English: short sentences, the active voice, simple tenses, one instruction in each sentence of a procedure, and one meaning for each word. Code, commands, quoted errors and the user's words SHALL stay exact. The role contract SHALL hold these rules, and the PM SHALL follow them in its own written records.

#### Scenario: A ledger entry with a command
- **WHEN** the PM records a failed check in the ledger
- **THEN** the entry uses short sentences in the active voice and quotes the command and its error exactly

### Requirement: The bug hunter's report

The bug hunter SHALL write its report with the bug hunt report template and SHALL use `BUG-` finding IDs. It MAY run disposable trials in a temporary folder outside the repository.

#### Scenario: A trial that shows a trigger
- **WHEN** the bug hunter runs the code to show a trigger
- **THEN** it runs the trial in a temporary folder outside the repository, and its `BUG-` finding links the evidence


## MODIFIED Requirements

### Requirement: Roles name the active skill and the profile

The PM SHALL write a change brief for each change before the first assignment. The brief SHALL give the change root, the branch and base, the path of the project's profile, the name and path of the skill that started the work when there is one, the planning files to read, the review settings of the change, each add-on that is on with its path and readers, and the code area and permitted paths of each task group.

#### Scenario: Apply started the work
- **WHEN** the user starts implementation with the OpenSpec apply skill and the PM assigns a developer
- **THEN** the change brief names that skill and the path of its instructions, and the assignment names the brief

#### Scenario: An assignment does not repeat the change
- **WHEN** the PM assigns a review of a task group
- **THEN** the assignment names the brief and gives the target, the reserved IDs and the report path, and it does not restate the proposal, the design or the profile

### Requirement: Hand-backs are short and in plain words

A specialist's hand-back SHALL start with its result and SHALL be at most 15 lines, the return block included. Details SHALL go in the report or, for a developer, in the files it changed.

#### Scenario: A developer hands back a large task group
- **WHEN** a developer finishes a task group with many changed files
- **THEN** its hand-back starts with the result, is at most 15 lines, and names the files and checks without describing each edit

### Requirement: The bug hunter proves each break

The bug hunter SHALL look for how its target can break outside the agreed scenarios. Each finding SHALL give a concrete trigger: the input, state or failure, and the path through the code that reaches the break. A risk with no trigger SHALL be a note in the report, not a finding. Each finding SHALL suggest a prevention within the profile's "Scope of robustness".

#### Scenario: A risk with no path
- **WHEN** the bug hunter suspects that a file could be locked by another program, and finds no path in the target that opens the file in a way that can fail
- **THEN** it records a note, not a finding
