## MODIFIED Requirements

### Requirement: Work is split by code area

The PM SHALL split each change into task groups by code area, where each area needs one mental model. Each group SHALL be one developer assignment, small enough to end well inside one usage window. Two developers SHALL run at the same time only when their groups share no files and neither needs the other's result, and the second one SHALL work in its own worktree, which the PM creates. The agent limit and the test runs of reviewers are in their own requirements.

#### Scenario: Two groups touch the same file
- **WHEN** two task groups both change one file
- **THEN** the PM assigns them one after the other, not at the same time

## ADDED Requirements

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

Before it writes the first planning file of a change, the PM SHALL check that the base commit has the profile that the PM reads. When the PM reads a profile and the base commit does not have it, the PM SHALL stop and ask the user.

#### Scenario: A base with no profile
- **WHEN** the base commit has no `.agents/profile.md`, for example while the adoption of Crew is not merged yet
- **THEN** the PM stops before it writes a planning file, says why, and asks the user how to go on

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
