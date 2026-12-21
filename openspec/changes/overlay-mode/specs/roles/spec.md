## MODIFIED Requirements

### Requirement: The base has the profile

Before it writes the first planning file of a change, the PM SHALL check that the base commit has the profile that the PM reads. When the PM reads a profile and the base commit does not have it, the PM SHALL stop and ask the user. In overlay mode the profile is outside the repository, so this check SHALL NOT apply; the PM checks instead that the overlay folder has the profile.

#### Scenario: A base with no profile
- **WHEN** the base commit has no `.agents/profile.md`, for example while the adoption of Crew is not merged yet
- **THEN** the PM stops before it writes a planning file, says why, and asks the user how to go on

#### Scenario: A team repository in overlay mode
- **WHEN** the repository has `crew.overlay` in its Git configuration and the overlay folder has `profile.md`
- **THEN** the PM plans the change with no profile in the base commit
