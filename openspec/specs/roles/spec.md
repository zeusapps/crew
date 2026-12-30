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

Hand-backs, reports, the ledger, OpenSpec artifacts and commit messages SHALL follow the core rules of ASD-STE100 Simplified Technical English: short sentences, the active voice, simple tenses, one instruction in each sentence of a procedure, and one meaning for each word. Code, commands and quoted errors SHALL stay exact. The role contract SHALL hold these rules, and the PM SHALL follow them in its own written records.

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

The PM SHALL start each change from the base branch: `commits.defaultBranch` of the profile, or the repository's default branch when the profile does not set it. In unattended work, a change that needs an earlier named change that is not merged yet SHALL start from that change's branch. The change branch MAY be in the current checkout or in a new worktree; the PM SHALL record a worktree's path in the ledger.

#### Scenario: A work repository with a develop branch
- **WHEN** the profile has `"commits": { "defaultBranch": "develop" }` and the user asks for a new change
- **THEN** the PM creates the change branch from `develop`, and the brief's base commit is a commit of `develop`

#### Scenario: A change in its own worktree
- **WHEN** the PM creates a worktree for a change
- **THEN** the worktree starts from the base branch, and the ledger records its path

#### Scenario: Overnight changes that build on each other
- **WHEN** the user named two changes for unattended work and the second needs the first, which waits at gate B
- **THEN** the second change starts from the first change's branch, its ledger says so, and it merges only after the first one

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

Before each push, also one that standing approval covers, the PM SHALL compare what each new commit holds with what it meant to commit, for example with `git show --stat`, and fix a wrong commit before the push.

#### Scenario: A commit that misses a file
- **WHEN** a commit of the PM holds less than the PM meant to commit
- **THEN** the PM adds a commit with the missing part, and pushes only after the check passes

#### Scenario: A push on standing approval
- **WHEN** the profile has standing approval for the pull request and the PM is about to push with no question
- **THEN** the PM makes the same comparison first

### Requirement: The slow suite runs once per review target

Only the role that the profile's "Slow suite" entry names SHALL run that suite, once per review target. The assignment of that role SHALL name the suite. A developer SHALL NOT run the whole suite, and SHALL run the single tests of it that its assignment names.

#### Scenario: The developer changes an interface
- **WHEN** a developer changes an interface in a project whose profile has a slow suite
- **THEN** it runs every test of "Interface tests" and the single slow tests that its assignment names, and its hand-back does not list the whole slow suite as a missing check

#### Scenario: A fix after the review
- **WHEN** a fix changes the implementation after QA ran the slow suite
- **THEN** the fixed target is a new review target, and QA runs the suite once in the recheck when the fix can affect it

### Requirement: Tests and checks run headless

Every role SHALL run tests, checks and trials with no visible window, and SHALL NOT take the focus from the user. The only exception SHALL be a visible check that the user approved. When a command unexpectedly opens a window, the role SHALL report it to the PM and SHALL NOT run that command again in the same form.

#### Scenario: A developer runs browser tests
- **WHEN** a developer runs the browser tests of an interface
- **THEN** it uses the headless form, and no browser or app window opens on the user's screen

#### Scenario: A test opens a window
- **WHEN** a test command that the profile gives as headless opens the app's window
- **THEN** the role names the command in its hand-back, and the PM tells the user and proposes a fix in the project

### Requirement: Visible checks need the user's word

Only QA SHALL run the checks of the profile's "Visible checks" entry, together, once per review target, and only when the change is of a kind that the entry names. The PM SHALL ask the user before they start. When the user names a change for unattended work, its visible checks SHALL be allowed while the user is away. A visible check that did not run SHALL be reported as not performed.

#### Scenario: A change of the window code
- **WHEN** a change touches the startup of the app, and the profile lists the smoke test as a visible check for that
- **THEN** the PM asks the user before QA starts it, and QA runs all visible checks of the target one after the other

#### Scenario: The user says no
- **WHEN** the user does not want windows on the screen now
- **THEN** QA marks the visible checks not performed with that reason, and the PM names them at gate B as not verified

#### Scenario: A change with no effect on the window
- **WHEN** a change touches only code that the entry does not name
- **THEN** no visible check runs, and the PM does not ask

#### Scenario: A profile that lists a window check in another place
- **WHEN** a profile from before this rule lists a smoke test of the real window under "Tests", and the change touches the window
- **THEN** the PM treats it as a visible check, asks the user before QA runs it, and proposes to move it to "Visible checks"

#### Scenario: A visible check in the platform checks
- **WHEN** the profile's platform checks name a visible check, and the change is not of a kind that the entry names
- **THEN** the check does not apply to that change

### Requirement: Required checks are authorized with the work

When the user authorizes work on a change, the checks that the profile and the workflow require for it SHALL be authorized too. The PM and the specialists SHALL run them without asking the user. Visible checks SHALL be the exception. This SHALL NOT widen the profile's "Safety" section, a limit that the user set, or the permissions of the client.

#### Scenario: QA runs the build and the tests
- **WHEN** the user approved the plan and QA needs the build and the test commands of the profile
- **THEN** QA runs them, and neither QA nor the PM asks the user first

#### Scenario: The client refuses a command
- **WHEN** the client or its permission mode refuses a required check
- **THEN** the role reports the check as not run with the exact reason, continues independent work, and does not run the check in another way to get past the refusal

### Requirement: The user can name changes for unattended work

The user MAY name changes that the PM plans and builds while the user is away. For those changes only, the PM SHALL approve the plan in the user's place, and SHALL choose where it would ask the user to pick between reasonable options. "Continue", "next" and silence SHALL NOT start unattended work.

#### Scenario: Two steps overnight
- **WHEN** the user says "build steps 5 and 6 tonight, approve the plans yourself"
- **THEN** the PM plans and builds steps 5 and 6 up to gate B, and starts no other step

#### Scenario: Continue is not enough
- **WHEN** the user says only "continue" before they leave
- **THEN** the PM stops at gate A as usual

### Requirement: Unattended work keeps the other stops

In unattended work, the PM SHALL still wait for the user before a push, a merge, an archive or a release, and at each other stop of its role, except the choice between reasonable options. When one named change must wait, the PM SHALL go on with the other named changes that do not depend on the answer.

#### Scenario: A finding stays open
- **WHEN** a finding of a named change is still open after `fixRounds` rounds during the night
- **THEN** the PM stops that change, records the question in the ledger, and goes on with a named change that does not depend on it

#### Scenario: The work needs an account
- **WHEN** a named change turns out to need a paid account
- **THEN** the PM does not create it, and asks the user when they are back

#### Scenario: A waiting change with uncommitted files
- **WHEN** a named change must wait and has implementation files that are not committed
- **THEN** the PM commits its records, and starts the next named change in its own worktree, so that the files of the two changes do not mix

### Requirement: Gate B shows the choices in the user's place

At gate B of a change with choices in the user's place, the PM SHALL list each one in plain words: what it chose, the other option, and where the user can see the result. The PM SHALL ask the user to keep or change them. A changed choice SHALL be done in the same change before the push.

#### Scenario: Ten choices in the morning
- **WHEN** the PM made ten choices overnight and the user is back
- **THEN** the gate B message lists all ten before it asks for approval, and any trial steps that the PM gives cover those the user can see

#### Scenario: The user approves the list
- **WHEN** the user sees the list and approves gate B with no change
- **THEN** the PM records that the user kept the choices

### Requirement: No uncommitted PM records in the main checkout

When the PM stops for the user, its own records SHALL be committed or be in the change's own worktree. They go on the change branch. With no open change branch, they go on the base branch with `commits.flow` `merge`, or on a new branch from it with `pull-request`. The commit SHALL hold only records that pass the hygiene search. The PM SHALL NOT commit while a run is active, because the commit changes the review identity.

#### Scenario: The user starts a new session after gate A
- **WHEN** the PM waits at gate A in the main checkout and the user starts another session there
- **THEN** `git status` shows no record of the first change, and its records are in a commit on its change branch

#### Scenario: The checkout has other edits
- **WHEN** the checkout also has uncommitted edits of the user or implementation files that are not reviewed
- **THEN** the PM commits only its own record paths and names the remaining files to the user

#### Scenario: A note after the merge
- **WHEN** the PM writes a closing record after the change is merged, with `commits.flow` `merge`
- **THEN** it commits the record on the base branch before it stops, and pushes it only with the user's approval

#### Scenario: A wish between two changes
- **WHEN** no change is open, `commits.flow` is `merge`, and the PM writes a wish of the user in the roadmap
- **THEN** it commits the roadmap on the base branch before it stops, with no implementation file in the commit

#### Scenario: The archive after a pull request
- **WHEN** the team merged the pull request and the user approved the archive
- **THEN** the PM commits the archive and the main specs on a new branch from the base branch, and pushes it only with the user's approval

### Requirement: User decisions are paraphrased

A written record SHALL give what the user decided, its scope and its limits, in the writer's own words. It SHALL give the project reason when a later reader needs it. It SHALL NOT quote the user. Text that the user gives as content of the product SHALL stay exact. The rule SHALL apply in overlay mode too.

#### Scenario: A decision given with a remark
- **WHEN** the user says "ugh, fine, drop the export button, nobody I know uses it"
- **THEN** the record says that the export button is removed because it has no known use, and has no quote and no remark

#### Scenario: Text for the product
- **WHEN** the user gives the exact label for a button
- **THEN** the record gives that label exactly

### Requirement: Records hold no private context

A written record SHALL NOT hold personal remarks of the user, or details about the user's employer, team, private projects or habits. When such a detail affects the design, the record SHALL state it as a general requirement. Names and terms that the repository already holds SHALL be allowed: the product, its parts, and the tools and services that its files name. No record SHALL hold data about the product's customers or users.

#### Scenario: A detail that affects the design
- **WHEN** the user explains that their office network blocks a package site, and this affects the design
- **THEN** the record says that the install must work without that site, and does not mention the office

#### Scenario: A detail with no effect
- **WHEN** the user mentions a private detail that affects no decision
- **THEN** no record holds it

#### Scenario: A product term in a team repository
- **WHEN** a spec in the store of a team repository names a service that the repository's code already names
- **THEN** the record may use that name, and QA reports no hygiene finding for it

#### Scenario: A detail that the repository does not hold
- **WHEN** the user says which group asked for a feature, and no file of the repository says so
- **THEN** no record names that group

#### Scenario: Customer data in a trial
- **WHEN** QA sees the data of a real customer in the output of a trial
- **THEN** its report describes the kind of data and holds none of its values

### Requirement: A recorded permission keeps its limits

When the user allows unattended work, the PM SHALL record each named change, each permission and each limit as a paraphrase. The record SHALL NOT allow more than the user did. When the meaning is not clear, the PM SHALL ask before the unattended work starts. With no answer, the PM SHALL use the narrower meaning.

#### Scenario: A permission with a limit
- **WHEN** the user allows the PM to build two named changes overnight, but not to change the database
- **THEN** the record names both changes and the limit on the database

#### Scenario: A permission that is not clear
- **WHEN** the user's message can mean one change or two, and the user does not answer the PM's question
- **THEN** the PM records and builds only the change that the user certainly named

### Requirement: QA reads for quotes and private context

QA's hygiene check SHALL include reading the text that the change adds to any record, for quotes of the user and private context. The records include the roadmap, the main specs and, in overlay mode, the change folder in the store. QA SHALL report a hit as a hygiene finding, by file, line and category, without repeating the text. Text that was there before the change SHALL NOT be a finding.

#### Scenario: A new record quotes the user
- **WHEN** a planning file of the change quotes the user
- **THEN** QA reports a hygiene finding with the file and line, and the finding does not repeat the quote

#### Scenario: A roadmap line outside the review target
- **WHEN** the change adds a line to the roadmap, and the review target does not name the roadmap
- **THEN** QA reads that line too

#### Scenario: Records in overlay mode
- **WHEN** the change folder is in the store of an overlay, outside Git
- **THEN** QA reads all text of that folder

#### Scenario: An old quote in a changed file
- **WHEN** a change adds a line to a file that has an older quote of the user
- **THEN** QA checks the added line and reports no finding for the older quote

### Requirement: The PM reads its records before a commit

Before the PM commits text that no QA report covers, it SHALL read that text for quotes of the user and private context, as part of its hygiene search. The PM's instructions SHALL say that the contract's rules on user decisions and private context apply to every record of the PM.

#### Scenario: A plan before the first review
- **WHEN** the PM commits the planning files at gate A
- **THEN** it has read them for quotes and private context, and commits only files that pass

#### Scenario: An ordinary decision
- **WHEN** the user answers a question at a gate, with no unattended work
- **THEN** the PM records the answer as a paraphrase, under the same rules

### Requirement: Specialist roles take the profile's path from the brief

A specialist role file SHALL NOT give a fixed path for the project's profile. A specialist SHALL read the profile at the path that its brief gives. Text for the PM, and the how-to, SHALL name both places of the profile: `.agents/profile.md` in the repository, and `profile.md` in the overlay folder in overlay mode.

#### Scenario: Search of the specialist roles
- **WHEN** a search runs over the four specialist role files for `.agents/profile.md`
- **THEN** it finds no match

#### Scenario: QA in overlay mode
- **WHEN** QA gets an assignment in a repository in overlay mode
- **THEN** it reads the profile at the path that the brief gives, and no text of its role names another path

### Requirement: Comments on an open pull request are findings

While a pull request of a change is open, the PM SHALL read its state, its checks and its new comments each time it resumes the change. A comment that asks for a change SHALL become a finding of the change, with a `PR-` ID and the link of the comment. Its fix SHALL go to the developer, and QA SHALL recheck it before the push. The PM SHALL NOT answer or resolve a comment in the user's place.

#### Scenario: A reviewer asks for a small change
- **WHEN** a comment asks for a rename in code that the change added
- **THEN** the PM records it as `PR-001` with the comment's link, assigns it to the developer, has QA recheck it, and commits the fix as a new commit on the change branch

#### Scenario: A comment that changes the agreed behavior
- **WHEN** a comment asks for behavior that the plan does not hold
- **THEN** the PM assigns nothing, and asks the user with a recommendation and a draft of an answer

#### Scenario: The push of a fix without standing approval
- **WHEN** a fix for a comment is verified and the profile's approval setting is `ask`
- **THEN** the PM asks the user before it pushes the fix

#### Scenario: Nothing new on the pull request
- **WHEN** the PM resumes a change that waits for its pull request, and the pull request is open with no new comment and no failed check
- **THEN** the PM says so and starts no run

### Requirement: The PM reads the pull request text before it opens it

Before the PM opens a pull request or changes its title or description, it SHALL read that text for secrets, quotes of the user and private context, as part of its hygiene search. In overlay mode the text SHALL name no file of the store, no report and no finding ID.

#### Scenario: A description in overlay mode
- **WHEN** the PM writes the description of a pull request for a repository in overlay mode
- **THEN** the description gives the change and its checks in plain words, and names no ledger, no report and no finding ID

#### Scenario: A remark of the user in the description
- **WHEN** the draft of a description holds a personal remark of the user
- **THEN** the PM takes it out before it opens the pull request
