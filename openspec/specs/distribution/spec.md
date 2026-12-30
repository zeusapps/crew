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

The repository SHALL be a Claude Code plugin marketplace. Its plugin `crew` SHALL contain the agents `developer`, `qa`, `code-analyzer` and `bug-hunter`, each with its model and with its effort where the role sets one, the PM output style without forcing it, a `pm` skill, the review identity script, and Crew's add-ons in `addons/`. The `pm` skill SHALL load the workflow and give the paths of the kit's files.

#### Scenario: Agents in a session
- **WHEN** Claude Code starts with the plugin folder loaded, and the user asks which subagents the session can start
- **THEN** the session lists `crew:developer`, `crew:qa`, `crew:code-analyzer` and `crew:bug-hunter`

#### Scenario: A repository selects the PM output style
- **WHEN** a repository's settings select the output style `crew:PM` and a session starts there
- **THEN** the session follows the PM role from its first message, before any skill runs

#### Scenario: Output style is optional
- **WHEN** the plugin is enabled and the user did not choose the PM output style
- **THEN** the session keeps the user's output style

#### Scenario: Add-ons copied unchanged
- **WHEN** the build runs
- **THEN** each `addon.md` in the plugin and in the Codex kit folder has the text of its source in `addons/`, with `{{crew}}` replaced by the client's kit folder as in every copy, no generated mark, and its front matter on the first line

### Requirement: Codex roles

Crew SHALL provide Codex roles named `crew-developer`, `crew-qa`, `crew-code-analyzer` and `crew-bug-hunter`, each with its model and with its reasoning effort where the role sets one, and the `pm` skill for Codex. The Codex kit folder SHALL hold Crew's add-ons in `addons/`.

#### Scenario: Roles in a Codex session
- **WHEN** Codex starts with the roles installed
- **THEN** the four `crew-` roles are available for delegation, and `~/.crew/addons/` holds Crew's add-ons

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

### Requirement: The PM output style holds the PM role

The PM output style SHALL contain the PM role text, generated from the same source file as the Codex PM skill, so that a session with the style selected acts as the PM without running a skill.

#### Scenario: One PM text for both clients
- **WHEN** the build runs
- **THEN** the PM output style and the Codex PM skill carry the same PM role text from `roles/pm.md`

### Requirement: The opsx plugin

The marketplace SHALL hold a second plugin, `opsx`, with one command for each of the 12 OpenSpec workflow skills: propose, explore, new, continue, apply, update, ff, sync, archive, bulk-archive, verify and onboard. Each command SHALL tell the session to run the matching `openspec-*` skill with the user's words. The build SHALL make the commands from one list. Only the user SHALL start a command. The plugin is for Claude Code only.

#### Scenario: The old command name
- **WHEN** a Claude Code session has the `opsx` plugin enabled and the user types `/opsx:propose add search`
- **THEN** the session runs the `openspec-propose` skill with the words "add search"

#### Scenario: The session does not start a command itself
- **WHEN** the build makes the `opsx` commands
- **THEN** each command's front matter has `disable-model-invocation: true`

#### Scenario: A skill that is not installed
- **WHEN** the user types `/opsx:onboard` in a repository whose OpenSpec skills do not include `openspec-onboard`
- **THEN** the session says that the skill is not installed, and does not do the work another way

### Requirement: Codex finds the PM through AGENTS.md

The README and the how-to SHALL give the exact line that a repository puts in its `AGENTS.md` so that the Codex main agent acts as the PM: "In Codex, the main agent is the PM and uses the `crew-pm` skill before the first repository work." The how-to SHALL say that Codex answers as itself until the first repository work.

#### Scenario: A repository adopts Crew
- **WHEN** a user follows the README's first-session steps for Codex
- **THEN** they copy the exact line into `AGENTS.md`, and a new Codex session loads `crew-pm` before its first repository work

### Requirement: The installation is checked by questions

The how-to SHALL check the installation in each client by asking a new session two questions: "who are you?" and "which subagents can you start?". The answers SHALL show the PM role and the four Crew roles of that client. The how-to SHALL NOT depend on the `/agents` command.

#### Scenario: Claude Code after an update of the kit
- **WHEN** the user restarts Claude Code in an adopted repository and asks the two questions
- **THEN** the session answers as the Crew PM and lists `crew:developer`, `crew:qa`, `crew:code-analyzer` and `crew:bug-hunter`

### Requirement: The README states what a machine needs

The README SHALL state what a machine needs before the install: PowerShell 7 with an install command for Windows and one for macOS, Git, and OpenSpec at the version of the pin file with its install command. It SHALL say that Windows PowerShell 5.1 is not enough, and that the specialists run `pwsh` for the review identity script.

#### Scenario: A new Windows machine
- **WHEN** a user reads the README on a Windows machine that has only Windows PowerShell 5.1
- **THEN** the README tells them to install PowerShell 7 and gives the command, before any step that runs `pwsh`

#### Scenario: The OpenSpec version to install
- **WHEN** a reader looks for the OpenSpec version to install
- **THEN** the README names the pin file as the source of the version and gives the install command

### Requirement: The kit holds the policies for both clients

The build SHALL copy each policy file of `policies/` into the kit folder of each client, as it copies the add-ons: with the text of its source, with `{{crew}}` replaced by the client's kit folder, with no generated mark, and with its front matter on the first line. The `pm` skill of each client SHALL name the workflow, and SHALL say where the file of each policy is: the project's file for a policy that the profile lists, and the kit's file otherwise.

#### Scenario: Policies copied unchanged
- **WHEN** the build runs
- **THEN** each file of `policies/` is in the Claude Code plugin and in the Codex kit folder with the text of its source, and the build's verify mode reports a hand edit of a copy as out of date

#### Scenario: The same reading list in both clients
- **WHEN** the PM starts its first repository work in Claude Code or in Codex
- **THEN** its `pm` skill names the workflow and the rule for finding each policy's file, with the paths of that client's kit folder

#### Scenario: A new policy file of the kit
- **WHEN** the kit gets a new file under `policies/`
- **THEN** the build copies it, and `crew check` treats its name as a policy name, with no change to either script
