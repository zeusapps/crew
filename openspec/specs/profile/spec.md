# profile Specification

## Purpose
Defines what a project supplies to Crew and how the project extends Crew without changing Crew's rules.

## Requirements

### Requirement: A profile template

Crew SHALL provide a profile template with these sections: product, commands, layout, product rules, scope of robustness, tests, safety, settings, and extensions. The template SHALL say for each section what the project writes in it, with an example.

#### Scenario: A new project fills the template
- **WHEN** a user copies the template into a repository and fills every section
- **THEN** the specialists find in it every project fact that Switchyard's project facts gave them

### Requirement: Settings are limited to Crew's

The profile's settings section SHALL accept only the settings that Crew defines: `addons` (the add-ons that are on), `policies` (the policies that the project replaces with its own file), `review` (the review settings), `models` (the model of each role), `platforms` (the platforms with the required checks for each), `clients` (the AI clients that need matched behavior), `commits` (the commit rules), and the extensions `roles` and `skills`.

#### Scenario: Unknown setting
- **WHEN** a profile contains a setting that Crew does not define
- **THEN** `crew check` reports it

#### Scenario: The old optional roles key
- **WHEN** a profile contains `optionalRoles`
- **THEN** `crew check` reports an error that says to use `addons`

#### Scenario: The policies setting
- **WHEN** a profile contains `"policies": ["feedback"]` and the project has its own `feedback` policy file
- **THEN** `crew check` reports no problem for the setting

### Requirement: Projects extend and never relax

A profile's product rules, scope of robustness, tests and safety sections SHALL add requirements to Crew's rules. A profile SHALL NOT remove or relax a rule of the core. A project MAY replace a policy with its own file, as the `policies` capability says. Nothing else in a project SHALL change a rule of a policy. When a profile contradicts the core, or a default policy that the project did not replace, the PM SHALL follow Crew and report the conflict to the user.

#### Scenario: A profile allows specialists to commit
- **WHEN** a profile says that the developer may commit
- **THEN** the PM keeps the rule that specialists never commit, and tells the user about the conflict

#### Scenario: A profile's text contradicts a default policy
- **WHEN** a profile's "Product rules" section says that the PM may push without asking, and the project replaces no policy
- **THEN** the PM follows Crew's default `approvals` policy, and tells the user that such a rule belongs in the project's own `approvals` policy

### Requirement: Extensions are registered

The profile's extensions section SHALL list each role and skill that the project adds. A role entry SHALL give the role's name, its purpose, when the PM uses it, and its finding prefix. The `review` setting SHALL say where a registered role reviews. A skill entry SHALL give the skill's name and when the PM uses it. The PM SHALL start only Crew's roles and roles registered in the profile.

#### Scenario: A registered project role
- **WHEN** a project adds a role, registers it with a finding prefix, and names it in `review.final`
- **THEN** the PM assigns it the final review, and reserves finding IDs with that prefix

#### Scenario: An unregistered project role
- **WHEN** a project's agent folder has a role that its profile does not register
- **THEN** the PM does not assign work to it, and `crew check` reports it

#### Scenario: The old review tier key
- **WHEN** a role entry contains `reviewTier`
- **THEN** `crew check` reports an error that says to use the `review` setting

### Requirement: The template guides product rules and rules for specialists

The template's "Product rules" section SHALL ask for the project's follow-up list and its roadmaps, and SHALL say what the PM does with no standing roadmap. The template SHALL say that specialists do not read "Product rules", and SHALL name the sections that they read, so that a rule for specialists goes in one of them.

#### Scenario: A product decision that changes code
- **WHEN** a project has a decision that the developer must follow, such as "No feature may need a network"
- **THEN** the template tells the author to write it in a section that specialists read, not only in "Product rules"

#### Scenario: A project with no standing roadmap
- **WHEN** a project starts ideas with OpenSpec explore and writes a roadmap only for each effort
- **THEN** its "Product rules" name the follow-up list and the folder of effort roadmaps, and the PM finds its next step as the `roles` capability says

### Requirement: The default branch is the base of every change

`commits.defaultBranch` SHALL name the branch that every change starts from and merges into. When the profile does not set it, the repository's default branch SHALL be used. The template SHALL say this, with `develop` as an example for a repository that integrates on a branch other than `main`.

#### Scenario: A repository that integrates on develop
- **WHEN** the profile sets `"defaultBranch": "develop"`
- **THEN** changes start from `develop` and merge into `develop`, and `main` is not touched

### Requirement: The commit flow

`commits.flow` SHALL say how a change reaches `commits.defaultBranch`: `merge`, the default, where the PM merges after the CI run passes and the user approves; or `pull-request`, where the PM pushes the change branch and opens a pull request into `commits.defaultBranch` after the approval that `commits.pullRequestApproval` asks for, and never merges. With `pull-request`, the change SHALL close when the pull request is merged.

#### Scenario: A team repository with pull requests
- **WHEN** the profile has `"commits": { "defaultBranch": "develop", "flow": "pull-request" }` and the user approves gate B
- **THEN** the PM pushes the change branch and opens a pull request into `develop`, and does not merge it

#### Scenario: Waiting for the team
- **WHEN** the pull request is still open
- **THEN** the ledger's Stage line says that the change waits for the pull request, and the PM archives the change only after it is merged and the user approves the archive

### Requirement: A slow suite has its own entry

The template's "Commands" section SHALL offer an optional "Slow suite" entry, apart from "Interface tests", for a suite that is too slow for each developer run. The entry SHALL give the command, the role that runs it, and the reason. The role SHALL be QA when the entry names none, and SHALL be a role that reviews the finished change.

#### Scenario: A project with a browser suite of ten minutes
- **WHEN** a project's full browser suite takes about ten minutes and its unit tests take seconds
- **THEN** the template tells the author to put the unit tests under "Interface tests" and the full browser suite under "Slow suite", with QA as the role that runs it

#### Scenario: A project with no slow suite
- **WHEN** a profile has no "Slow suite" entry
- **THEN** the profile is valid, and the developer runs every test of "Interface tests" when an interface changes

### Requirement: Test commands are headless

The template's "Commands" section SHALL ask for the headless form of each test command. It SHALL offer an optional "Visible checks" entry for a check that must open a visible window. The entry SHALL give the command, the reason that it cannot be headless, and the changes that need it.

#### Scenario: A browser suite with a headless option
- **WHEN** a project's browser tests can run with or without a visible browser
- **THEN** the template tells the author to write the headless command

#### Scenario: A smoke test of the real window
- **WHEN** a project has a smoke test that opens the app's real window
- **THEN** the author writes it under "Visible checks", for example for changes of the window, the startup or the packaging, and not under "Tests" or "Slow suite"

### Requirement: A project skill for the pull request

`commits.pullRequestSkill` MAY name a skill that the profile registers in `skills`. With it, the PM SHALL use that skill for the host's part of a pull request: the push of the change branch, opening the pull request, and reading its state, its checks and its comments. The PM SHALL then run no host command itself. Without it, the PM SHALL use `gh`. The setting SHALL be valid only with the `pull-request` flow.

#### Scenario: A profile with a skill
- **WHEN** the profile has the `pull-request` flow and `"pullRequestSkill": "team-pr"`, registers `team-pr` in `skills`, and the pull request is approved
- **THEN** the PM opens the pull request with `team-pr` and runs no host command itself, and the ledger records the link, the pushed commit and the result of the checks

#### Scenario: A profile without a skill
- **WHEN** the profile has the `pull-request` flow and no `pullRequestSkill`
- **THEN** the PM opens the pull request with `gh pr create`

#### Scenario: The Azure add-on is on
- **WHEN** the profile turns on the `azure` add-on and names no `pullRequestSkill`
- **THEN** the PM uses `gh`, because the add-on does not choose the host of the code

### Requirement: The limits of the pull request skill

A pull request skill SHALL NOT widen what the PM may do. Whatever its text says, the PM SHALL NOT merge or approve the pull request, push the change to another branch than the change branch, or change an implementation file itself. Without the user's word, it SHALL NOT force a push or write a comment in the user's name. When the skill's text asks for one of these, the PM SHALL leave it out and tell the user.

#### Scenario: A skill that merges after the checks
- **WHEN** the text of the project's skill says to merge the pull request when its checks pass
- **THEN** the PM opens the pull request, does not merge it, and tells the user about the conflict

#### Scenario: A forced push with the user's word
- **WHEN** the user tells the PM to rebase the change branch and to force the push
- **THEN** the PM may do it, for that push only

### Requirement: Standing approval for the pull request

`commits.pullRequestApproval` SHALL be `ask`, the default, or `standing`. With `ask`, the PM SHALL stop at gate B before the push and the pull request. With `standing`, the PM SHALL push the change branch and open the pull request without that stop when the change meets the conditions of standing approval. The user's review of the result SHALL then be in the pull request. The setting SHALL be valid only with the `pull-request` flow.

#### Scenario: No approval setting
- **WHEN** the profile has the `pull-request` flow and no `pullRequestApproval`
- **THEN** the PM stops at gate B before the push, as before this setting

#### Scenario: A change that meets every condition
- **WHEN** the profile has `"pullRequestApproval": "standing"` and an accepted change meets every condition
- **THEN** the PM pushes the change branch and opens the pull request with no question, and then tells the user the link, what was checked and on which system, and which findings are deferred

#### Scenario: The ledger after standing approval
- **WHEN** the PM opens a pull request on standing approval
- **THEN** the ledger has a User decisions row that starts with `Standing approval:`, and the Stage line says that the change waits for the pull request

### Requirement: Conditions of standing approval

Standing approval SHALL apply only when all of these hold: the change is not unattended work, and the user approved its plan at gate A in person; the completion criteria hold and the change is committed; no finding and no question waits for the user; no required check is unverified or not performed; and the change starts from the base branch. When one does not hold, the PM SHALL stop at gate B.

#### Scenario: A plan approved in person, then unattended work
- **WHEN** the user approved the plan of a change in person and then named the change for unattended work, and the profile has standing approval
- **THEN** the PM stops at gate B and does not push, as for every unattended change

#### Scenario: A check that did not run
- **WHEN** the user did not allow the visible checks of a change, and the profile has standing approval
- **THEN** the PM stops at gate B and names those checks as not verified

#### Scenario: A plan that the PM approved in the user's place
- **WHEN** the user named a change for unattended work, the PM approved its plan, and the profile has standing approval
- **THEN** the PM stops at gate B and shows the list of its choices before it asks

#### Scenario: A change on another change's branch
- **WHEN** a change starts from the branch of an earlier change that is not merged
- **THEN** the PM stops at gate B for it

### Requirement: What standing approval never covers

Standing approval SHALL cover only the push of the change branch and the pull request, and a later push of new commits to that branch under the same conditions. It SHALL NOT cover a merge, an approval of the pull request, a forced push, a push to another branch, an archive or a release.

#### Scenario: After the team merges
- **WHEN** the team merged a pull request that the PM opened on standing approval
- **THEN** the PM asks the user before it archives the change

#### Scenario: A verified fix on an open pull request
- **WHEN** a fix for a comment is verified, the conditions hold again, and the profile has standing approval
- **THEN** the PM pushes the new commit to the change branch with no question

#### Scenario: A fix that needs a rewrite of pushed commits
- **WHEN** a fix would need a forced push
- **THEN** the PM asks the user first, also with standing approval
