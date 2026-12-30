# Spec Delta

## MODIFIED Requirements

### Requirement: Review setting problems

The check SHALL report an error for a role in `review.groups` or `review.final` that is not QA, the code analyzer, the role of an add-on that is on, or a registered role; for a `review.final` that does not name `qa`; for a `review.fixRounds` that is not a whole number from 1 to 5; for a `review.suggestions` that is not `defer` or `fix-small`; and for a `review` or `commits` value that is not one object.

#### Scenario: Fix rounds out of range
- **WHEN** a profile sets `review.fixRounds` to 6
- **THEN** the check reports an error that gives the allowed range

#### Scenario: An unknown suggestions value
- **WHEN** a profile sets `"review": { "suggestions": "fix-all" }`
- **THEN** the check reports an error that lists `defer` and `fix-small`

#### Scenario: A known suggestions value
- **WHEN** a profile sets `"review": { "suggestions": "fix-small" }`
- **THEN** the check reports no problem for the entry
