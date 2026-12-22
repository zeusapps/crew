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

The profile's settings section SHALL accept only the settings that Crew defines: `addons` (the add-ons that are on), `review` (the review settings), `platforms` (the platforms with the required checks for each), `clients` (the AI clients that need matched behavior), `commits` (the commit rules), and the extensions `roles` and `skills`.

#### Scenario: Unknown setting
- **WHEN** a profile contains a setting that Crew does not define
- **THEN** `crew check` reports it

#### Scenario: The old optional roles key
- **WHEN** a profile contains `optionalRoles`
- **THEN** `crew check` reports an error that says to use `addons`

### Requirement: Projects extend and never relax

A profile's product rules, scope of robustness, tests and safety sections SHALL add requirements to Crew's rules. A profile SHALL NOT remove or relax a rule of Crew. When a profile contradicts a Crew rule, the PM SHALL follow Crew and report the conflict to the user.

#### Scenario: A profile allows specialists to commit
- **WHEN** a profile says that the developer may commit
- **THEN** the PM keeps the rule that specialists never commit, and tells the user about the conflict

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

`commits.flow` SHALL say how a change reaches `commits.defaultBranch`: `merge`, the default, where the PM merges after the CI run passes and the user approves; or `pull-request`, where the PM pushes the change branch and opens a pull request into `commits.defaultBranch` at gate B, and never merges. With `pull-request`, the change SHALL close when the pull request is merged.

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
