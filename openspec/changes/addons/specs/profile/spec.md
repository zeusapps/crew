## MODIFIED Requirements

### Requirement: Settings are limited to Crew's

The profile's settings section SHALL accept only the settings that Crew defines: `addons` (the add-ons that are on), `review` (the review settings), `platforms` (the platforms with the required checks for each), `clients` (the AI clients that need matched behavior), `commits` (the commit rules), and the extensions `roles` and `skills`.

#### Scenario: Unknown setting
- **WHEN** a profile contains a setting that Crew does not define
- **THEN** `crew check` reports it

#### Scenario: The old optional roles key
- **WHEN** a profile contains `optionalRoles`
- **THEN** `crew check` reports an error that says to use `addons`

### Requirement: Extensions are registered

The profile's extensions section SHALL list each role and skill that the project adds. A role entry SHALL give the role's name, its purpose, when the PM uses it, and its finding prefix. The `review` setting SHALL say where a registered role reviews. A skill entry SHALL give the skill's name and when the PM uses it. The PM SHALL start only Crew's roles and roles registered in the profile.

#### Scenario: A registered project role
- **WHEN** a project adds a role, registers it with a finding prefix, and names it in `review.final`
- **THEN** the PM assigns it the final review, and reserves finding IDs with that prefix

#### Scenario: An unregistered project role
- **WHEN** a project's agent folder has a role that its profile does not register
- **THEN** the PM does not assign work to it, and `crew check` reports it

#### Scenario: The old review tier key
- **WHEN** a role entry contains `reviewTier`
- **THEN** `crew check` reports an error that says to use the `review` setting
