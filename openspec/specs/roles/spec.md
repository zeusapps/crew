# roles Specification

## Purpose
Defines Crew's roles and the rules every role follows, so that one set of instructions serves every project that installs Crew.

## Requirements

### Requirement: Crew ships four roles

Crew SHALL provide a PM role for the main session and three specialist roles: developer, QA and code analyzer. Crew SHALL also provide the bug hunter, an optional specialist role that only its add-on turns on. The specialist roles SHALL keep the responsibilities, ownership limits, checks and return block of Switchyard's roles as of commit `07aa7ec`, except where another requirement of this spec changes them.

#### Scenario: Role set in a session
- **WHEN** a user starts a session with Crew installed
- **THEN** the developer, QA, code-analyzer and bug-hunter roles are available as subagents, and the PM role is available to the main session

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

### Requirement: Specialists keep the shared checkout safe

A specialist SHALL NOT run `git stash`, `git reset`, `git checkout -- <path>`, `git restore`, `git clean`, `git switch`, `git rebase`, `git worktree add` or `git worktree remove` in the shared checkout. The role contract SHALL hold this rule.

#### Scenario: A developer wants a clean state for a trial
- **WHEN** a developer needs the base version of a file for a trial
- **THEN** it reads the file with `git show <commit>:<path>` into a temporary folder outside the repository, and it does not reset or restore the file in the checkout

### Requirement: Work is split by code area

The PM SHALL split each change into task groups by code area, where each area needs one mental model. Each group SHALL be one developer assignment, small enough to end well inside one usage window. Two developers SHALL run at the same time only when their groups share no files and neither needs the other's result, and the second one SHALL work in its own worktree, which the PM creates. At most four agents SHALL run at the same time.

#### Scenario: Two groups touch the same file
- **WHEN** two task groups both change one file
- **THEN** the PM assigns them one after the other, not at the same time

### Requirement: Screenshots follow the profile

The profile's "Tests" section SHALL say whether QA takes screenshots, and of which screens or states. When it asks for them, QA SHALL take them for the scenarios it names, save them in the change's `screenshots/` folder with the names that the assignment reserves, and link them from its report. The PM SHALL look at them before acceptance and SHALL link them in its report at gate B. When the profile asks for none, QA SHALL take a screenshot only when a finding needs one as evidence.

#### Scenario: A project with no screenshots
- **WHEN** the profile says that QA takes no screenshots, and QA reviews an interface change
- **THEN** QA records what it saw in words, and takes a screenshot only for a finding that needs one

#### Scenario: A project with screenshots
- **WHEN** the profile asks for a screenshot of each changed screen, and QA reviews an interface change
- **THEN** QA saves one screenshot for each changed screen in the change's `screenshots/` folder and links each from its report

### Requirement: Every failed report write has a fallback

When a role cannot write its assigned report, for any reason, it SHALL try once, SHALL NOT retry through another tool or a shell, and SHALL return the full report text in its final response, with the failure in the return block's limitations. The PM SHALL save that text at the reserved path, under a header that names the reviewer and the failure.

#### Scenario: A write fails with no clear reason
- **WHEN** a reviewer's write of its report fails, and the client gives no refusal message
- **THEN** the reviewer returns the report as text, and the PM saves it at the reserved path

### Requirement: Roles have a turn limit where the client allows one

Each Crew specialist role SHALL declare a turn limit in its source. The build SHALL write it as `maxTurns` in the Claude Code agent file. Codex roles have no turn limit setting, and the how-to SHALL record this under "Known client restrictions" with its evidence.

#### Scenario: Claude Code agent file
- **WHEN** the build makes the Claude Code agent files
- **THEN** each agent file has `maxTurns` with the value from its role source

### Requirement: The bug hunter proves each break

The bug hunter SHALL look for how its target can break outside the agreed scenarios. Each finding SHALL give a concrete trigger: the input, state or failure, and the path through the code that reaches the break. A risk with no trigger SHALL be a note in the report, not a finding. Each finding SHALL suggest a prevention within the profile's "Scope of robustness".

#### Scenario: A risk with no path
- **WHEN** the bug hunter suspects that a file could be locked by another program, and finds no path in the target that opens the file in a way that can fail
- **THEN** it records a note, not a finding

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
