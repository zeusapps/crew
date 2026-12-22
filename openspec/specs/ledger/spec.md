# ledger Specification

## Purpose
Defines the ledger of a change: one file that a new session resumes from, that keeps every decision, and that records how each agent run ended. It also defines how an older ledger is brought to the current format, so that a kit update never loses the state of a change in progress.

## Requirements

### Requirement: One ledger file for each change

Each change SHALL have one ledger at `reports/ledger.md` in the change folder. The kit SHALL supply its template at `templates/ledger.md`. The PM SHALL be the only role that writes the ledger. Crew's role and workflow text SHALL name no other ledger file.

#### Scenario: A new change
- **WHEN** the PM starts the first run of a change that has no reports
- **THEN** the PM creates `reports/ledger.md` from the template before the run starts

#### Scenario: No other ledger name
- **WHEN** a search runs over the Markdown files in `roles/`, `skills/`, `templates/`, `docs/`, `plugin/` and `codex/`, except `docs/roadmap.md`, for `findings.md` and `handoff.md`
- **THEN** it finds nothing. The scripts are not searched, because `crew migrate` is the one place that knows the older formats

### Requirement: Format version

The first line of a ledger SHALL be `Ledger format: <n>`, where `<n>` is a whole number. The first line of the template SHALL be the current version. A ledger is current when its first line is the same as the template's first line.

#### Scenario: A current ledger
- **WHEN** a change's `reports/ledger.md` starts with the template's first line
- **THEN** the PM, `crew check` and `crew migrate` treat it as current

#### Scenario: An older format
- **WHEN** a ledger starts with `Ledger format: 1` and the template starts with `Ledger format: 2`
- **THEN** the ledger needs migration

### Requirement: Sections

The ledger SHALL have these sections, in this order, under fixed headings: Now, Current orchestrator, User decisions, Runs, Findings, History, Follow-ups, Completion. Their content and the rules for each SHALL be those of `docs/ledger.md`.

#### Scenario: The template
- **WHEN** the template is read
- **THEN** it has the version line and the eight headings in this order, and each section has the columns or fields that `docs/ledger.md` gives

### Requirement: Resume from the ledger

A session that resumes a change SHALL read the Now block, the Current orchestrator block, the runs with the outcome `running` and the open findings, in this order, before it assigns work. It SHALL record the real outcome of each `running` run before it starts a new one.

#### Scenario: An interrupted run
- **WHEN** a session resumes and the Runs table has a row with the outcome `running`
- **THEN** the PM checks that run's outputs and the target identity, records the real outcome and the end time, and then assigns new work

#### Scenario: Another active session
- **WHEN** the Current orchestrator block names a different session that may still be active
- **THEN** the PM asks the user before it takes over the ledger

### Requirement: A run is recorded before it starts

The PM SHALL add each agent run to the Runs table with the outcome `running` before the run starts, with its role, client and resolved model, scope, base and reserved finding IDs. When the run returns, the PM SHALL record the end time and one outcome from the table in `docs/ledger.md`.

#### Scenario: A run that a usage limit stops
- **WHEN** a usage limit stops a run
- **THEN** its row shows the outcome `stopped: usage limit` and the time it ended

#### Scenario: A run that fails to start
- **WHEN** a run returns without doing any work
- **THEN** its row shows the outcome `failed start`, and its reserved IDs are not used again

### Requirement: Rewritten and added-only parts

The PM SHALL rewrite only the Now block and the Current orchestrator block, the state cells of the tables, the counts line and the position of a finding's row. It SHALL only add to every other part. The one exception SHALL be the redaction of a hygiene finding, recorded without the value.

#### Scenario: A change of state
- **WHEN** a review starts, a run returns or the user decides something
- **THEN** the Now block shows the new state in at most 15 lines, and the History has a new dated entry

#### Scenario: A quote in an older row
- **WHEN** QA finds a quote of the user in an older row of User decisions
- **THEN** the PM replaces the quote with a paraphrase, and the History records the redaction without the quote

### Requirement: Follow-ups at closing

Before a change is archived, the Follow-ups section SHALL have one row for each deferred finding, with where it went.

#### Scenario: Archive with deferred findings
- **WHEN** the change has deferred findings and the PM prepares to archive it
- **THEN** each deferred finding has a Follow-ups row that names its new place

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

### Requirement: A migration keeps the older text

When it migrates, `crew migrate` SHALL write a current ledger that holds the older ledger's text word for word in a section "Before format <n>" after Completion, where `<n>` is the current version. It SHALL add the text of a `reports/handoff.md`, when there is one, word for word to the same section, and remove that file.

#### Scenario: A handoff file
- **WHEN** a change to migrate has `reports/handoff.md`
- **THEN** its text is in the "Before format" section of the new ledger, and the file is gone

### Requirement: A migration fills what it can read

`crew migrate` SHALL fill the Current orchestrator, Runs and Findings sections from the older ledger where it can read them, mark each Runs value that it cannot rebuild as `not recorded`, and leave the Now block and the User decisions for the PM. The items of its "Not read" line SHALL come in the same order on every run.

#### Scenario: An older table with no end time
- **WHEN** the older ledger's run table has no column for the end time
- **THEN** each new Runs row has `not recorded` in its Ended cell

#### Scenario: The same order on every run
- **WHEN** `crew migrate` runs twice on two copies of the same older ledger that lacks several sections
- **THEN** both "Not read" lines are the same

### Requirement: A migration stays in the reports folder

`crew migrate` SHALL move and remove the older files with plain file operations and run no Git command, so that it works the same in a sandbox that blocks writes to `.git` and in a folder that Git does not track. It SHALL touch no file outside the change's `reports/` folder.

#### Scenario: A folder that Git does not track
- **WHEN** `crew migrate` runs on a change folder outside any Git repository
- **THEN** it migrates the ledger the same way, and no file outside the change's `reports/` folder changes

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

### Requirement: Choices in the user's place are recorded apart

The PM SHALL record each choice that it makes in the user's place as a row of User decisions that starts with "In the user's place:". The row SHALL give the choice and the main other option. The row SHALL NOT read as the user's own decision. When the user keeps or changes the choice, the PM SHALL add a row for that decision.

#### Scenario: A plan approved overnight
- **WHEN** the PM approves the plan of a change that the user named for unattended work
- **THEN** User decisions has a row that paraphrases the user's permission with its named changes and limits, and a later row "In the user's place: Gate A, plan approved"

#### Scenario: The user changes a choice
- **WHEN** the user changes one of the choices at gate B
- **THEN** the PM adds a row with the user's decision, and the row of the choice stays as it was
