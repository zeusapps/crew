## ADDED Requirements

### Requirement: Model setting problems

The check SHALL report an error for a `models` value that is not one object; a key that is not `overrides` and not a role that the setting may name; a role value that is not a model name or an object with `model` and an optional `effort`; an unknown model or effort; and an `overrides` value other than `ask` and `never`.

#### Scenario: An unknown model
- **WHEN** a profile sets `"models": { "qa": "gpt-6" }`
- **THEN** the check reports an error that names the value and the allowed models

#### Scenario: The removed value
- **WHEN** a profile sets `"overrides": "allowed"`
- **THEN** the check reports an error that names `ask` and `never`

#### Scenario: A role that is not on
- **WHEN** a profile names `bug-hunter` in `models` and the `bug-hunter` add-on is off
- **THEN** the check reports an error that says the role is not on
