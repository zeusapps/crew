# addons Specification

## Purpose
Defines add-ons: sets of rules that a project turns on in its profile to extend Crew's base, and Crew's own add-ons.

## Requirements

### Requirement: An add-on is a folder of rules

An add-on SHALL be a folder named after the add-on, with a file `addon.md`. The file SHALL start with front matter that has `name` (the folder name), `description` and `readers` (the roles that read it), and MAY have `role` (a role that the add-on turns on) and `section` (a profile section that the add-on needs). The body SHALL hold the add-on's rules. Crew's add-ons SHALL be in the kit's `addons/` folder, and a project's own in `.agents/addons/`, or in `<overlay>/addons/` in overlay mode.

#### Scenario: A project writes its own add-on
- **WHEN** a project adds `.agents/addons/release-notes/addon.md` with valid front matter and lists `release-notes` in its `addons` setting
- **THEN** `crew check` reports no problem for it, and the PM gives its path to the roles that it names as readers

#### Scenario: A project add-on in overlay mode
- **WHEN** a repository in overlay mode has `<overlay>/addons/release-notes/addon.md` with valid front matter, and the overlay's profile lists `release-notes`
- **THEN** `crew check` reports no problem for it from the main checkout and from a new worktree, and neither holds a copy of the file

### Requirement: The profile turns add-ons on

The profile's `addons` setting SHALL list the add-ons that are on. An add-on that the list does not name SHALL be off, and no agent SHALL read it. A Crew role that an add-on turns on SHALL be installed in both clients, and the PM SHALL start it only when its add-on is on.

#### Scenario: An add-on that is off
- **WHEN** the profile's `addons` setting is an empty list
- **THEN** the brief names no add-on, and the PM does not start the bug hunter

### Requirement: Add-on rules reach their readers

The PM SHALL read each add-on that is on before it plans a change. The change brief SHALL name each add-on that is on, with its path and its readers. Each role SHALL read the add-on files that the brief names for it. An add-on's rules SHALL add to Crew's rules and SHALL NOT relax one. When an add-on contradicts a Crew rule, the PM SHALL follow Crew and report the conflict to the user.

#### Scenario: QA reads an add-on
- **WHEN** an add-on that is on names `qa` as a reader
- **THEN** the brief gives QA that add-on's path, and QA follows its rules in addition to its own

### Requirement: Add-on names do not shadow Crew's

A project's add-on SHALL NOT use the name of a Crew add-on, and SHALL NOT start with `crew`.

#### Scenario: A project add-on named azure
- **WHEN** a project has `.agents/addons/azure/addon.md`
- **THEN** `crew check` reports an error for it

### Requirement: The bug hunter add-on

Crew SHALL ship the add-on `bug-hunter`, which turns on the bug hunter role. Its rules SHALL tell the PM that the bug hunter reviews where the `review` setting names it, that it rechecks its own findings, and that its notes are not findings.

#### Scenario: The bug hunter at the final review
- **WHEN** the profile has `"addons": ["bug-hunter"]` and `"review": { "final": ["qa", "bug-hunter"] }`
- **THEN** the PM assigns the finished change to QA and the bug hunter, and reserves `BUG-` finding IDs for the bug hunter

### Requirement: The Azure add-on

Crew SHALL ship the add-on `azure`, which needs the profile section "Azure". That section SHALL name the subscriptions and resource groups in scope and the roles that may run `az`. Only those roles SHALL run `az`, and only in that scope. A command that creates, changes, restarts or deletes a resource SHALL need the user's approval: a specialist SHALL return the need to the PM and SHALL NOT run it.

#### Scenario: QA needs to restart an app
- **WHEN** QA, allowed to run `az`, finds that a trial needs a restart of an app in scope
- **THEN** QA does not restart it, and returns the need to the PM, who asks the user

#### Scenario: Azure on without its section
- **WHEN** the profile lists `azure` in `addons` and has no "Azure" section
- **THEN** `crew check` reports an error that names the missing section

### Requirement: Azure output stays out of the repository

No agent SHALL run an `az` command that prints secrets unless the user asks for that command. Raw `az` output SHALL stay in a temporary folder outside the repository, and a committed file SHALL quote only a short excerpt with no secrets and no personal data.

#### Scenario: A reviewer needs an app's settings
- **WHEN** QA needs the settings of an app in scope to explain a failure
- **THEN** it reads the setting names without their values, keeps the raw output outside the repository, and quotes only the names it needs in its report
