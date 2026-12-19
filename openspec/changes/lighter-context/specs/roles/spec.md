## MODIFIED Requirements

### Requirement: Roles name the active skill and the profile

The PM SHALL write a change brief for each change before the first assignment. The brief SHALL give the change root, the branch and base, the path of the project's profile, the name and path of the skill that started the work when there is one, the planning files to read, and the code area and permitted paths of each task group. Every specialist assignment SHALL name the brief and SHALL give only what the brief does not: the task or finding IDs, the review target, the reserved IDs and report paths, and any limits of that run. Crew's own roles carry the role contract in their instructions. An assignment to a project's role SHALL also give the path of the role contract.

#### Scenario: Apply started the work
- **WHEN** the user starts implementation with the OpenSpec apply skill and the PM assigns a developer
- **THEN** the change brief names that skill and the path of its instructions, and the assignment names the brief

#### Scenario: An assignment does not repeat the change
- **WHEN** the PM assigns a review of a task group
- **THEN** the assignment names the brief and gives the target, the reserved IDs and the report path, and it does not restate the proposal, the design or the profile

## ADDED Requirements

### Requirement: Hand-backs are short and in plain words

A specialist's hand-back SHALL start with its result and SHALL be at most 15 lines, the return block included. Details SHALL go in the report or, for a developer, in the files it changed. Hand-backs, reports, the ledger, OpenSpec artifacts and commit messages SHALL follow the core rules of ASD-STE100 Simplified Technical English: short sentences, the active voice, simple tenses, one instruction in each sentence of a procedure, and one meaning for each word. Code, commands, quoted errors and the user's words SHALL stay exact. The role contract SHALL hold these rules, and the PM SHALL follow them in its own written records.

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
