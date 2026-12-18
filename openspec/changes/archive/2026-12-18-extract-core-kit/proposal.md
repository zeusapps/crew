# Proposal

## Why

Switchyard, WorkLog and Bell Tower each carry their own copy of the delegated workflow, and every copy has drifted from the others. Step 1 of the [roadmap](../../../docs/roadmap.md) puts one copy in Crew, so that later steps improve it in one place and every project gets the improvement.

## What Changes

- Crew gets generic versions of Switchyard's PM, developer, QA and code-analyzer roles, its orchestrator workflow and its three report templates. Product names and project lines become references to the project's profile.
- Crew's QA role also gets WorkLog's QA heuristics: time passes, state grows, input focus, scope filters, residue, and errors, parsers and environment. This is the only intended difference from Switchyard's current behavior.
- A role contract holds the rules that every role follows, Crew's own roles and a project's added roles alike.
- A profile template describes what a project supplies: commands, layout, product rules, scope of robustness, tests, safety, settings Crew defines, and a registry of the project's own roles and skills.
- A build script makes the Claude Code plugin (agents `crew:developer`, `crew:qa`, `crew:code-analyzer`, the PM output style, a `pm` skill, `review-identity.ps1`) and the Codex roles (`crew-developer`, `crew-qa`, `crew-code-analyzer`) from the same role files. The repository is its own plugin marketplace.
- An install script copies the Codex roles and skills to the user-level folders, or to a folder given for tests.
- `crew check` reports where a repository breaks the open-closed rules, and compares OpenSpec versions.
- Crew pins the OpenSpec version it is tested with, and a document gives the upgrade procedure.

## Capabilities

### New Capabilities

- `roles`: the role set, the generic role instructions, the role contract and the QA heuristics
- `profile`: what a project's profile contains and how it extends Crew without changing Crew's rules
- `distribution`: how one set of role files becomes the Claude Code plugin and the Codex roles, and how each machine installs them
- `crew-check`: the conformance report for a repository
- `openspec-versions`: the pinned OpenSpec version, its check and the upgrade procedure

### Modified Capabilities

None. Crew has no specs yet.

## Non-goals

- The ledger format as a template and workflow rules: step 2. This change keeps Switchyard's current findings template.
- Shorter hand-backs, the change brief, splitting by code area, git safety, plain-language rules, voice and names: step 3.
- The bug hunter and cloud access: step 4.
- The move to OpenSpec 2: step 4a. This change pins the version in use today.
- Any edit in Switchyard, WorkLog or Bell Tower: steps 5 and 7. Overlay mode: step 6.

## Impact

- New files in this repository only: `roles/`, `templates/`, `plugin/`, `codex/`, `scripts/`, `tests/`, `docs/`, the marketplace manifest and `openspec-version.txt`.
- Nothing is installed on this machine by this change. Trials use `--plugin-dir` and a temporary folder for Codex.
- New dependency for tests: Pester for PowerShell 7.
