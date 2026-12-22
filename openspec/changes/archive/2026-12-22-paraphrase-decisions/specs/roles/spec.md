# Spec Delta

## MODIFIED Requirements

### Requirement: Written records use plain words

Hand-backs, reports, the ledger, OpenSpec artifacts and commit messages SHALL follow the core rules of ASD-STE100 Simplified Technical English: short sentences, the active voice, simple tenses, one instruction in each sentence of a procedure, and one meaning for each word. Code, commands and quoted errors SHALL stay exact. The role contract SHALL hold these rules, and the PM SHALL follow them in its own written records.

#### Scenario: A ledger entry with a command
- **WHEN** the PM records a failed check in the ledger
- **THEN** the entry uses short sentences in the active voice and quotes the command and its error exactly

## ADDED Requirements

### Requirement: User decisions are paraphrased

A written record SHALL give what the user decided, its scope and its limits, in the writer's own words. It SHALL give the project reason when a later reader needs it. It SHALL NOT quote the user. Text that the user gives as content of the product SHALL stay exact. The rule SHALL apply in overlay mode too.

#### Scenario: A decision given with a remark
- **WHEN** the user says "ugh, fine, drop the export button, nobody I know uses it"
- **THEN** the record says that the export button is removed because it has no known use, and has no quote and no remark

#### Scenario: Text for the product
- **WHEN** the user gives the exact label for a button
- **THEN** the record gives that label exactly

### Requirement: Records hold no private context

A written record SHALL NOT hold personal remarks of the user, or details about the user's employer, team, private projects or habits. When such a detail affects the design, the record SHALL state it as a general requirement. The names of public projects that the repository already holds are allowed.

#### Scenario: A detail that affects the design
- **WHEN** the user explains that their office network blocks a package site, and this affects the design
- **THEN** the record says that the install must work without that site, and does not mention the office

#### Scenario: A detail with no effect
- **WHEN** the user mentions a private detail that affects no decision
- **THEN** no record holds it

### Requirement: A recorded permission keeps its limits

When the user allows unattended work, the PM SHALL record each named change, each permission and each limit as a paraphrase. The record SHALL NOT allow more than the user did. When the meaning is not clear, the PM SHALL ask before the unattended work starts. With no answer, the PM SHALL use the narrower meaning.

#### Scenario: A permission with a limit
- **WHEN** the user allows the PM to build two named changes overnight, but not to change the database
- **THEN** the record names both changes and the limit on the database

#### Scenario: A permission that is not clear
- **WHEN** the user's message can mean one change or two, and the user does not answer the PM's question
- **THEN** the PM records and builds only the change that the user certainly named

### Requirement: QA reads for quotes and private context

QA's hygiene check SHALL include reading the text that the change adds to any record, for quotes of the user and private context. The records include the roadmap, the main specs and, in overlay mode, the change folder in the store. QA SHALL report a hit as a hygiene finding, by file, line and category, without repeating the text. Text that was there before the change SHALL NOT be a finding.

#### Scenario: A new record quotes the user
- **WHEN** a planning file of the change quotes the user
- **THEN** QA reports a hygiene finding with the file and line, and the finding does not repeat the quote

#### Scenario: A roadmap line outside the review target
- **WHEN** the change adds a line to the roadmap, and the review target does not name the roadmap
- **THEN** QA reads that line too

#### Scenario: Records in overlay mode
- **WHEN** the change folder is in the store of an overlay, outside Git
- **THEN** QA reads all text of that folder

#### Scenario: An old quote in a changed file
- **WHEN** a change adds a line to a file that has an older quote of the user
- **THEN** QA checks the added line and reports no finding for the older quote

### Requirement: The PM reads its records before a commit

Before the PM commits text that no QA report covers, it SHALL read that text for quotes of the user and private context, as part of its hygiene search. The PM's instructions SHALL say that the contract's rules on user decisions and private context apply to every record of the PM.

#### Scenario: A plan before the first review
- **WHEN** the PM commits the planning files at gate A
- **THEN** it has read them for quotes and private context, and commits only files that pass

#### Scenario: An ordinary decision
- **WHEN** the user answers a question at a gate, with no unattended work
- **THEN** the PM records the answer as a paraphrase, under the same rules
