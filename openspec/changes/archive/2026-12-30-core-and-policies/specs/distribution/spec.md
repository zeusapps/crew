# Spec Delta

## ADDED Requirements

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
