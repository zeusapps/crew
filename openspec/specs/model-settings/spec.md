# model-settings Specification

## Purpose

Defines the profile setting that chooses the model and effort of each role in Claude Code, and whether the PM may ask to override them.

## Requirements

### Requirement: The models setting

The profile's settings MAY hold a `models` object. Each key SHALL be `overrides` or a role: the developer, QA, the code analyzer, the role of an add-on that is on, or a registered role. A role's value SHALL be a model name, or an object with `model` and an optional `effort`. The models SHALL be `haiku`, `sonnet`, `opus` and `fable`; the efforts `low`, `medium`, `high`, `xhigh` and `max`. `overrides` SHALL be `ask` or `never`, with the default `ask`.

#### Scenario: A thrifty pet project
- **WHEN** a profile sets `"models": { "developer": "sonnet", "code-analyzer": { "model": "sonnet", "effort": "medium" }, "overrides": "ask" }`
- **THEN** `crew check` reports no problem in the setting

### Requirement: The PM applies the models setting in Claude Code

On each Claude Code run of a role that the setting names, the PM SHALL pass the setting's model, and its effort when the setting gives one. A role or an effort that the setting does not name SHALL keep the role default. Any other model or effort is an override, which the PM SHALL NOT make on its own judgment: with `ask` it asks the user first; with `never` it makes none. The brief SHALL record the models of the change.

#### Scenario: A role the setting names
- **WHEN** the setting names `"code-analyzer": { "model": "sonnet", "effort": "medium" }` and the PM starts a code analyzer run in Claude Code
- **THEN** the run uses `sonnet` with effort `medium`, and the Runs row records it with no override reason

#### Scenario: An override with ask
- **WHEN** `overrides` is `ask` and the PM wants `opus` for one hard developer task
- **THEN** the PM asks the user before the run and records the answer in the User decisions

#### Scenario: An override with never
- **WHEN** `overrides` is `never` and a developer run fails twice on the setting's model
- **THEN** the PM tells the user and runs the next attempt on the setting's model

### Requirement: Codex keeps the role defaults

In Codex, the `models` setting SHALL have no effect, because the role files pin the model and the effort. The PM SHALL record once in the ledger's History that the setting was not applied, and why.

#### Scenario: A Codex session
- **WHEN** a Codex PM works on a change in a project whose profile has a `models` setting
- **THEN** the specialists run on their Codex role defaults, and the ledger's History says that the setting was not applied
