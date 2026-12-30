# Spec Delta

## MODIFIED Requirements

### Requirement: A profile that is still the template

`crew check` SHALL report a warning when the profile has the same text as the kit's profile template, with line endings, trailing spaces and the value of `commits.defaultBranch` left out. The warning SHALL say to fill every section. The rule SHALL apply with and without an overlay.

#### Scenario: A new overlay
- **WHEN** `crew overlay` wrote the profile from the template and nobody changed it
- **THEN** the check reports a warning that says to fill the profile, and exits with success if there are no errors

#### Scenario: A profile with its own text
- **WHEN** the profile differs from the template in any section
- **THEN** the check reports no template warning

#### Scenario: A new profile with a filled base branch
- **WHEN** `crew overlay` wrote the profile from the template with `"defaultBranch": "develop"`, and nobody changed anything else
- **THEN** the check reports the template warning
