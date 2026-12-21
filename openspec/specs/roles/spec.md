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

The PM SHALL split each change into task groups by code area, where each area needs one mental model. Each group SHALL be one developer assignment, small enough to end well inside one usage window. Two developers SHALL run at the same time only when their groups share no files and neither needs the other's result, and the second one SHALL work in its own worktree, which the PM creates. The agent limit and the test runs of reviewers are in their own requirements.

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

### Requirement: The agent limit follows the client

At most four agents SHALL run at the same time, and never more than the client's own limit for one session.

#### Scenario: A client with a lower limit
- **WHEN** the PM runs in Codex and the user's Codex configuration allows three subagents in one session
- **THEN** the PM runs at most three agents at the same time

### Requirement: Reviewers in one checkout run the full test suite one at a time

When reviewers of one target share a checkout or a worktree, only one of them at a time SHALL run the full test suite of the project.

#### Scenario: Two reviewers in one worktree
- **WHEN** QA and the code analyzer review the same target in one worktree, and the profile's commands include a full test suite
- **THEN** the assignments let only one of them run the full suite, or the PM starts the second run of the suite after the first one ends

### Requirement: A change starts from the base branch

The PM SHALL start each change from the base branch: `commits.defaultBranch` of the profile, or the repository's default branch when the profile does not set it. The change branch MAY be in the current checkout or in a new worktree; the PM SHALL record a worktree's path in the ledger.

#### Scenario: A work repository with a develop branch
- **WHEN** the profile has `"commits": { "defaultBranch": "develop" }` and the user asks for a new change
- **THEN** the PM creates the change branch from `develop`, and the brief's base commit is a commit of `develop`

#### Scenario: A change in its own worktree
- **WHEN** the PM creates a worktree for a change
- **THEN** the worktree starts from the base branch, and the ledger records its path

### Requirement: The base has the profile

Before it writes the first planning file of a change, the PM SHALL check that the base commit has the profile that the PM reads. When the PM reads a profile and the base commit does not have it, the PM SHALL stop and ask the user. In overlay mode the profile is outside the repository, so this check SHALL NOT apply; the PM checks instead that the overlay folder has the profile.

#### Scenario: A base with no profile
- **WHEN** the base commit has no `.agents/profile.md`, for example while the adoption of Crew is not merged yet
- **THEN** the PM stops before it writes a planning file, says why, and asks the user how to go on

#### Scenario: A team repository in overlay mode
- **WHEN** the repository has `crew.overlay` in its Git configuration and the overlay folder has `profile.md`
- **THEN** the PM plans the change with no profile in the base commit

### Requirement: The PM uses the OpenSpec skills

The PM SHALL do each OpenSpec step with the OpenSpec skill for it: explore, propose (or new and continue), apply, verify and archive. The PM's instructions SHALL name these skills. The PM SHALL NOT write a change's planning files by hand in place of the skill.

#### Scenario: A proposal after an exploration
- **WHEN** the user asks the PM to make a change from an idea that they explored
- **THEN** the PM uses the `openspec-propose` skill to create the change and its files

### Requirement: The PM's next step without a standing roadmap

The PM SHALL take its next step from, in this order: the open changes (`openspec list`), the roadmap of the current effort when the profile's "Product rules" name one, and the user. A new idea SHALL start with OpenSpec explore, and the PM SHALL offer explore instead of only noting the idea. The PM SHALL add an idea to a roadmap only when a roadmap exists for its effort.

#### Scenario: No roadmap and no open change
- **WHEN** the profile names no roadmap and `openspec list` shows no open change
- **THEN** the PM asks the user what to work on next

#### Scenario: A new idea
- **WHEN** the user tells the PM a new idea
- **THEN** the PM offers to explore it with OpenSpec explore, and starts no build

### Requirement: The PM checks a commit before the push

Before it asks to push, the PM SHALL compare what each new commit holds with what it meant to commit, for example with `git show --stat`, and fix a wrong commit before the push.

#### Scenario: A commit that misses a file
- **WHEN** a commit of the PM holds less than the PM meant to commit
- **THEN** the PM adds a commit with the missing part, and pushes only after the check passes
