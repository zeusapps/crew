# Spec Delta

## MODIFIED Requirements

### Requirement: Records hold no private context

A written record SHALL NOT hold personal remarks of the user, or details about the user's employer, team, private projects or habits. When such a detail affects the design, the record SHALL state it as a general requirement. Names and terms that the repository already holds SHALL be allowed: the product, its parts, and the tools and services that its files name. No record SHALL hold data about the product's customers or users.

#### Scenario: A detail that affects the design
- **WHEN** the user explains that their office network blocks a package site, and this affects the design
- **THEN** the record says that the install must work without that site, and does not mention the office

#### Scenario: A detail with no effect
- **WHEN** the user mentions a private detail that affects no decision
- **THEN** no record holds it

#### Scenario: A product term in a team repository
- **WHEN** a spec in the store of a team repository names a service that the repository's code already names
- **THEN** the record may use that name, and QA reports no hygiene finding for it

#### Scenario: A detail that the repository does not hold
- **WHEN** the user says which group asked for a feature, and no file of the repository says so
- **THEN** no record names that group

#### Scenario: Customer data in a trial
- **WHEN** QA sees the data of a real customer in the output of a trial
- **THEN** its report describes the kind of data and holds none of its values

## ADDED Requirements

### Requirement: Specialist roles take the profile's path from the brief

A specialist role file SHALL NOT give a fixed path for the project's profile. A specialist SHALL read the profile at the path that its brief gives. Text for the PM, and the how-to, SHALL name both places of the profile: `.agents/profile.md` in the repository, and `profile.md` in the overlay folder in overlay mode.

#### Scenario: Search of the specialist roles
- **WHEN** a search runs over the four specialist role files for `.agents/profile.md`
- **THEN** it finds no match

#### Scenario: QA in overlay mode
- **WHEN** QA gets an assignment in a repository in overlay mode
- **THEN** it reads the profile at the path that the brief gives, and no text of its role names another path
