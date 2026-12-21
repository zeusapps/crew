## ADDED Requirements

### Requirement: A migration writes its History entry

When it migrates a ledger, `crew migrate` SHALL write the first History entry itself: a heading with the UTC time and the event `crew migrate`, and the lines of its summary. The migrated ledger SHALL hold no placeholder of the template, such as `<timestamp> · <event>`, in its History section.

#### Scenario: A migrated ledger's History
- **WHEN** `crew migrate` converts an older ledger
- **THEN** the History section starts with an entry for the migration, with its time and summary, and holds no `<timestamp>` placeholder

### Requirement: The Stage line names its stage

The Now block's Stage line SHALL start with the number and name of a stage of the PM loop, for example `3. Review`, or with `Gate A` or `Gate B`, and MAY add what is running.

#### Scenario: A ledger waiting for gate B
- **WHEN** a change waits for the user's approval of push and merge
- **THEN** its Stage line starts with `Gate B`
