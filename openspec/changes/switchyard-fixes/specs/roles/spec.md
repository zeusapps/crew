# Spec Delta

## ADDED Requirements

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

## MODIFIED Requirements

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
