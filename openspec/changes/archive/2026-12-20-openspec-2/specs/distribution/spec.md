## ADDED Requirements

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


## MODIFIED Requirements

### Requirement: Claude Code plugin

The repository SHALL be a Claude Code plugin marketplace. Its plugin `crew` SHALL contain the agents `developer`, `qa`, `code-analyzer` and `bug-hunter`, each with its model and with its effort where the role sets one, the PM output style without forcing it, a `pm` skill, the review identity script, and Crew's add-ons in `addons/`. The `pm` skill SHALL load the workflow and give the paths of the kit's files.

#### Scenario: Agents in a session
- **WHEN** Claude Code starts with the plugin folder loaded
- **THEN** `/agents` lists `crew:developer`, `crew:qa`, `crew:code-analyzer` and `crew:bug-hunter`

#### Scenario: A repository selects the PM output style
- **WHEN** a repository's settings select the output style `crew:PM` and a session starts there
- **THEN** the session follows the PM role from its first message, before any skill runs

#### Scenario: Output style is optional
- **WHEN** the plugin is enabled and the user did not choose the PM output style
- **THEN** the session keeps the user's output style

#### Scenario: Add-ons copied unchanged
- **WHEN** the build runs
- **THEN** each `addon.md` in the plugin and in the Codex kit folder has the text of its source in `addons/`, with `{{crew}}` replaced by the client's kit folder as in every copy, no generated mark, and its front matter on the first line
