## MODIFIED Requirements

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

## ADDED Requirements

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
