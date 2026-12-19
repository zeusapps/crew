## MODIFIED Requirements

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
