# Spec Delta

## MODIFIED Requirements

### Requirement: Rewritten and added-only parts

The PM SHALL rewrite only the Now block and the Current orchestrator block, the state cells of the tables, the counts line and the position of a finding's row. It SHALL only add to every other part. The one exception SHALL be the redaction of a hygiene finding, recorded without the value.

#### Scenario: A change of state
- **WHEN** a review starts, a run returns or the user decides something
- **THEN** the Now block shows the new state in at most 15 lines, and the History has a new dated entry

#### Scenario: A quote in an older row
- **WHEN** QA finds a quote of the user in an older row of User decisions
- **THEN** the PM replaces the quote with a paraphrase, and the History records the redaction without the quote

### Requirement: Choices in the user's place are recorded apart

The PM SHALL record each choice that it makes in the user's place as a row of User decisions that starts with "In the user's place:". The row SHALL give the choice and the main other option. The row SHALL NOT read as the user's own decision. When the user keeps or changes the choice, the PM SHALL add a row for that decision.

#### Scenario: A plan approved overnight
- **WHEN** the PM approves the plan of a change that the user named for unattended work
- **THEN** User decisions has a row that paraphrases the user's permission with its named changes and limits, and a later row "In the user's place: Gate A, plan approved"

#### Scenario: The user changes a choice
- **WHEN** the user changes one of the choices at gate B
- **THEN** the PM adds a row with the user's decision, and the row of the choice stays as it was
