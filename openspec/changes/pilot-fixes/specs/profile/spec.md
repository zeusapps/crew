## ADDED Requirements

### Requirement: The template guides product rules and rules for specialists

The template's "Product rules" section SHALL ask for the project's follow-up list and its roadmaps, and SHALL say what the PM does with no standing roadmap. The template SHALL say that specialists read only "Commands", "Layout", "Scope of robustness", "Tests" and "Safety", so that a rule for specialists goes in one of them.

#### Scenario: A product decision that changes code
- **WHEN** a project has a decision that the developer must follow, such as "No feature may need a network"
- **THEN** the template tells the author to write it in a section that specialists read, not only in "Product rules"

#### Scenario: A project with no standing roadmap
- **WHEN** a project starts ideas with OpenSpec explore and writes a roadmap only for each effort
- **THEN** its "Product rules" name the follow-up list and the folder of effort roadmaps, and the PM finds its next step as the `roles` capability says

### Requirement: The default branch is the base of every change

`commits.defaultBranch` SHALL name the branch that every change starts from and merges into. When the profile does not set it, the repository's default branch SHALL be used. The template SHALL say this, with `develop` as an example for a repository that integrates on a branch other than `main`.

#### Scenario: A repository that integrates on develop
- **WHEN** the profile sets `"defaultBranch": "develop"`
- **THEN** changes start from `develop` and merge into `develop`, and `main` is not touched
