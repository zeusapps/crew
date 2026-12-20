## ADDED Requirements

### Requirement: A migration keeps the older text

When it migrates, `crew migrate` SHALL write a current ledger that holds the older ledger's text word for word in a section "Before format <n>" after Completion, where `<n>` is the current version. It SHALL add the text of a `reports/handoff.md`, when there is one, word for word to the same section, and remove that file.

#### Scenario: A handoff file
- **WHEN** a change to migrate has `reports/handoff.md`
- **THEN** its text is in the "Before format" section of the new ledger, and the file is gone

### Requirement: A migration fills what it can read

`crew migrate` SHALL fill the Current orchestrator, Runs and Findings sections from the older ledger where it can read them, mark each Runs value that it cannot rebuild as `not recorded`, and leave the Now block and the User decisions for the PM.

#### Scenario: An older table with no end time
- **WHEN** the older ledger's run table has no column for the end time
- **THEN** each new Runs row has `not recorded` in its Ended cell

### Requirement: A migration stays in the reports folder

`crew migrate` SHALL move and remove the older files with plain file operations and run no Git command, so that it works the same in a sandbox that blocks writes to `.git` and in a folder that Git does not track. It SHALL touch no file outside the change's `reports/` folder.

#### Scenario: A folder that Git does not track
- **WHEN** `crew migrate` runs on a change folder outside any Git repository
- **THEN** it migrates the ledger the same way, and no file outside the change's `reports/` folder changes


## MODIFIED Requirements

### Requirement: Older ledgers are migrated once

When a change's `reports/ledger.md` is missing or is not current, the PM SHALL run `crew migrate <change folder>` before any other work in that change. When the ledger is current, `crew migrate` SHALL do nothing and say so. When the change has no older ledger, it SHALL say so, and the PM SHALL create the ledger from the template. After a migration, the PM SHALL fill the Now block and the User decisions from the old text before it assigns work, and add a History entry that names the migration.

#### Scenario: A change in progress with the old ledger
- **WHEN** an open change has `reports/findings.md` in the template that step 1 copied, and no `reports/ledger.md`
- **THEN** `crew migrate` writes `reports/ledger.md` with the version line, the old file's full text under "Before format 1", the findings from its summary table and the runs from its assignment table. After `git add` of the `reports/` folder, `git status` shows a rename of `findings.md` to `ledger.md`

#### Scenario: Nothing is lost
- **WHEN** `crew migrate` converts a ledger
- **THEN** every line of the older ledger and of `handoff.md` appears unchanged in the new file

#### Scenario: A ledger the script cannot read
- **WHEN** the older ledger has sections that the template did not have, such as "Gates" or "Current state"
- **THEN** `crew migrate` keeps them only in the "Before format" section, says which sections it did not read, and exits with success

#### Scenario: Run twice
- **WHEN** `crew migrate` runs on a change that it has already migrated
- **THEN** it changes nothing and says that the ledger is current

#### Scenario: Archived changes
- **WHEN** `crew migrate` is given a folder under `openspec/changes/archive/`
- **THEN** it changes nothing and exits with an error that says archived changes keep their ledgers
