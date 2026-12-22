# Spec Delta

## MODIFIED Requirements

### Requirement: Choices in the user's place are recorded apart

The PM SHALL record each choice that it makes in the user's place as a row of User decisions that starts with "In the user's place:". The row SHALL give the choice and the main other option. The row SHALL NOT read as the user's own decision. When the user keeps or changes the choice, the PM SHALL add a row for that decision.

#### Scenario: A plan approved overnight
- **WHEN** the PM approves the plan of a change that the user named for unattended work
- **THEN** User decisions has a row that paraphrases the user's permission with its named changes and limits, and a later row "In the user's place: Gate A, plan approved"

#### Scenario: The user changes a choice
- **WHEN** the user changes one of the choices at gate B
- **THEN** the PM adds a row with the user's decision, and the row of the choice stays as it was
