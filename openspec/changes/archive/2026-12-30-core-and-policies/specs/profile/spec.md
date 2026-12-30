# Spec Delta

## MODIFIED Requirements

### Requirement: Settings are limited to Crew's

The profile's settings section SHALL accept only the settings that Crew defines: `addons` (the add-ons that are on), `policies` (the policies that the project replaces with its own file), `review` (the review settings), `models` (the model of each role), `platforms` (the platforms with the required checks for each), `clients` (the AI clients that need matched behavior), `commits` (the commit rules), and the extensions `roles` and `skills`.

#### Scenario: Unknown setting
- **WHEN** a profile contains a setting that Crew does not define
- **THEN** `crew check` reports it

#### Scenario: The old optional roles key
- **WHEN** a profile contains `optionalRoles`
- **THEN** `crew check` reports an error that says to use `addons`

#### Scenario: The policies setting
- **WHEN** a profile contains `"policies": ["feedback"]` and the project has its own `feedback` policy file
- **THEN** `crew check` reports no problem for the setting

### Requirement: Projects extend and never relax

A profile's product rules, scope of robustness, tests and safety sections SHALL add requirements to Crew's rules. A profile SHALL NOT remove or relax a rule of the core. A project MAY replace a policy with its own file, as the `policies` capability says. Nothing else in a project SHALL change a rule of a policy. When a profile contradicts the core, or a default policy that the project did not replace, the PM SHALL follow Crew and report the conflict to the user.

#### Scenario: A profile allows specialists to commit
- **WHEN** a profile says that the developer may commit
- **THEN** the PM keeps the rule that specialists never commit, and tells the user about the conflict

#### Scenario: A profile's text contradicts a default policy
- **WHEN** a profile's "Product rules" section says that the PM may push without asking, and the project replaces no policy
- **THEN** the PM follows Crew's default `approvals` policy, and tells the user that such a rule belongs in the project's own `approvals` policy
