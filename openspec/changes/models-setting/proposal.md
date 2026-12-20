# Proposal

## Why

The user wants to be thrifty with models in pet projects and generous at work (2026-12-20). Today each role's model and effort come from its role file, the same in every project, and the PM may pick another model for one run when it records a reason. A project cannot choose its own models, and it cannot stop or limit the PM's overrides. The user chose to have this before the Bell Tower pilot (2026-12-20), because Bell Tower is a pet project.

Claude Code is the user's main client; Codex runs only locally (2026-12-20). The setting is for Claude Code. In Codex the role files pin the model and the effort, and an assignment cannot override them (a known client restriction), so Codex keeps the role defaults. This is a recorded exception to the parity rule.

## What Changes

- A new profile setting `models`: for each role, a model, or a model and an effort; and `overrides`, which says whether the PM may ask the user to run a role on anything else: `ask` (the default) or `never`. The PM never picks another model or effort on its own judgment (the user's decision of 2026-12-20, ANALYSIS-001).
- The PM passes the setting's model and effort on every Claude Code run of a role that the setting names. A role that it does not name keeps its role default.
- The same rule replaces today's "Model selection" override for every role: an override needs the user's answer.
- `crew check` reports a `models` setting with an unknown role, model, effort or `overrides` value.
- The workflow, the PM role, the brief and profile templates and the how-to describe the setting.

## Capabilities

### New Capabilities

- `model-settings`: the `models` setting and how the PM applies it.

### Modified Capabilities

- `crew-check`: the checks of the `models` setting.

## Non-goals

- A setting for the PM's own model: the user picks it when they start the session.
- Codex: its role files pin the model and the effort.
- A machine-wide default for all projects. Each project's profile chooses.
- The Bell Tower pilot (step 5).

## Impact

- `roles/workflow.md` (Layers; Model selection), `roles/pm.md`, `templates/brief.md`, `templates/profile.md`, `docs/how-to.md`, `docs/profile-example.md`, `scripts/crew.ps1`, `tests/Check.Tests.ps1`, and the generated copies.
