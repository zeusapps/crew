# distribution Specification

## Purpose
Defines how one set of role files becomes the Claude Code plugin and the Codex roles, and how a machine installs and updates them.

## Requirements

### Requirement: One source for both clients

Crew SHALL generate the Claude Code agent files and the Codex role files from the same role files. Generated files SHALL say that they are generated and name their source, except the copies of the templates and the OpenSpec version pin, which SHALL be the same as their source, so that a file made from a template needs no edit before use. Running the build twice without a change to the sources SHALL produce identical files.

#### Scenario: Same instructions in both clients
- **WHEN** the build runs
- **THEN** the Claude Code developer agent and the Codex developer role carry the same instructions from the same source file

#### Scenario: Repeatable build
- **WHEN** the build runs twice with no source change
- **THEN** the second run changes no file

#### Scenario: Stale generated files
- **WHEN** a source role file changed and the build did not run
- **THEN** the build's verify mode reports the generated files as out of date and exits with an error

#### Scenario: Templates copied unchanged
- **WHEN** the build runs
- **THEN** each template in the Claude Code plugin and in the Codex files has the same text as its source in `templates/`, with no generated comment, and the ledger template starts with its version line

#### Scenario: Hand edit of a generated template
- **WHEN** someone edits a generated template and not its source
- **THEN** the build's verify mode reports that template as out of date and exits with an error

### Requirement: Claude Code plugin

The repository SHALL be a Claude Code plugin marketplace with one plugin named `crew`. The plugin SHALL contain the agents `developer`, `qa` and `code-analyzer`, each with its model and with its effort where the role sets one, the PM output style without forcing it, a `pm` skill, and the review identity script. The PM output style SHALL contain the PM role text, generated from the same source file as the Codex PM skill, so that a session with the style selected acts as the PM without running a skill. The `pm` skill SHALL load the workflow and give the paths of the kit's files.

#### Scenario: Agents in a session
- **WHEN** Claude Code starts with the plugin folder loaded
- **THEN** `/agents` lists `crew:developer`, `crew:qa` and `crew:code-analyzer`

#### Scenario: A repository selects the PM output style
- **WHEN** a repository's settings select the output style `crew:PM` and a session starts there
- **THEN** the session follows the PM role from its first message, before any skill runs

#### Scenario: Output style is optional
- **WHEN** the plugin is enabled and the user did not choose the PM output style
- **THEN** the session keeps the user's output style

### Requirement: Codex roles

Crew SHALL provide Codex roles named `crew-developer`, `crew-qa` and `crew-code-analyzer`, each with its model and with its reasoning effort where the role sets one, and the `pm` skill for Codex.

#### Scenario: Roles in a Codex session
- **WHEN** Codex starts with the roles installed
- **THEN** the three `crew-` roles are available for delegation

### Requirement: Install for Codex

An install script SHALL copy the Codex roles to the user's Codex agents folder and the skills to the user's skills folder. It SHALL accept a different home folder for tests. Running it again SHALL update the copies, remove Crew's files that the current build no longer contains, and leave the user's other files unchanged. It SHALL NOT write to any repository.

#### Scenario: Install into a test home
- **WHEN** the install script runs with a temporary home folder
- **THEN** the roles and skills appear under that folder and nothing changes in the real home folder

#### Scenario: Other files are kept
- **WHEN** the user's agents folder holds roles that are not Crew's
- **THEN** the install leaves them unchanged

#### Scenario: A role that Crew removed
- **WHEN** the user's agents folder holds a `crew-` role from an earlier build that the current build does not contain
- **THEN** the install removes it

### Requirement: Scripts run on Windows and macOS

Crew's scripts SHALL run in PowerShell 7 on Windows and macOS, and SHALL use no path separator, shell or tool that only one of them has.

#### Scenario: Script tests on Windows
- **WHEN** the script tests run in PowerShell 7 on Windows
- **THEN** they pass, and the report says which system ran them
