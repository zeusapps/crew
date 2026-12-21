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
