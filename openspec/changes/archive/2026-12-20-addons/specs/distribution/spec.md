## MODIFIED Requirements

### Requirement: Claude Code plugin

The repository SHALL be a Claude Code plugin marketplace with one plugin named `crew`. The plugin SHALL contain the agents `developer`, `qa`, `code-analyzer` and `bug-hunter`, each with its model and with its effort where the role sets one, the PM output style without forcing it, a `pm` skill, the review identity script, and Crew's add-ons in `addons/`. The PM output style SHALL contain the PM role text, generated from the same source file as the Codex PM skill, so that a session with the style selected acts as the PM without running a skill. The `pm` skill SHALL load the workflow and give the paths of the kit's files.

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

### Requirement: Codex roles

Crew SHALL provide Codex roles named `crew-developer`, `crew-qa`, `crew-code-analyzer` and `crew-bug-hunter`, each with its model and with its reasoning effort where the role sets one, and the `pm` skill for Codex. The Codex kit folder SHALL hold Crew's add-ons in `addons/`.

#### Scenario: Roles in a Codex session
- **WHEN** Codex starts with the roles installed
- **THEN** the four `crew-` roles are available for delegation, and `~/.crew/addons/` holds Crew's add-ons
