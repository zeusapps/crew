## ADDED Requirements

### Requirement: A migration reads older run states and statuses by their words

`crew migrate` SHALL read an older run state by its words, with the rules of `docs/ledger.md` in their order: still reserved, assigned or running gives `running`; partial or blocked gives `partial`; cancelled gives `stopped: PM`; returned, accepted or handed off gives `handed off`. Any other state SHALL give `not recorded` and be listed. A finding status that is not known as a whole SHALL be read by its first word, and each shortened status SHALL be listed.

#### Scenario: A finished run with details
- **WHEN** an older run state is `returned (done: build passed, full suite 2010 of 2010)`
- **THEN** the new Runs row has the outcome `handed off`

#### Scenario: A partial run in two spellings
- **WHEN** older run states are `partial returned; map/pin ready` and `returned (blocked: the 1.1 test fails)`
- **THEN** both new rows have the outcome `partial`

#### Scenario: A run that was still assigned
- **WHEN** an older run state is `assigned; DEV013 source handoff complete`
- **THEN** the new row has the outcome `running`

#### Scenario: A duplicate with its target
- **WHEN** an older finding has the status `duplicate of ANALYSIS-040`
- **THEN** the new row has the status `duplicate`, the count line counts it as a duplicate, and the "Not read" line lists the old text

#### Scenario: A state with no known word
- **WHEN** an older run state is `implementation released`
- **THEN** the new row has `not recorded`, and the "Not read" line lists the state

## MODIFIED Requirements

### Requirement: A migration fills what it can read

`crew migrate` SHALL fill the Current orchestrator, Runs and Findings sections from the older ledger where it can read them, mark each Runs value that it cannot rebuild as `not recorded`, and leave the Now block and the User decisions for the PM. The items of its "Not read" line SHALL come in the same order on every run.

#### Scenario: An older table with no end time
- **WHEN** the older ledger's run table has no column for the end time
- **THEN** each new Runs row has `not recorded` in its Ended cell

#### Scenario: The same order on every run
- **WHEN** `crew migrate` runs twice on two copies of the same older ledger that lacks several sections
- **THEN** both "Not read" lines are the same
