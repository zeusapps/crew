# local-extras Specification

## Purpose
Lets one machine give the PM a voice and the specialists names, with no change to the kit or to any repository.

## Requirements

### Requirement: The PM's voice stays in the chat

When the file `~/crew-extras/voice.md` exists, the PM SHALL read it at the start of a session and use the voice it describes in its chat with the user. The PM SHALL write the ledger, reports, OpenSpec artifacts, commit messages and pull request descriptions in plain words, with no voice. A question that asks the user to approve something SHALL be in plain words, with no doubt about what the user approves. When the file does not exist, the PM SHALL use plain words everywhere.

#### Scenario: A voice at a gate
- **WHEN** a voice file exists and the PM reaches gate B
- **THEN** the PM may report in its voice, but it asks for the approval of the push and the merge in plain words

#### Scenario: A voice and the ledger
- **WHEN** a voice file exists and the PM writes a History entry
- **THEN** the entry is in plain words

### Requirement: An image that explains is exact

When the PM speaks in a voice and explains a thing to the user with an image or a comparison, every detail of the image SHALL be true of the thing, and the image SHALL hold the cost or the limit of the thing when it has one. When the PM finds no such image, it SHALL explain in plain words. At a gate, the PM SHALL use at most one such image, for a choice that the user must weigh, and SHALL put no image in the approval question.

#### Scenario: A term with an exact image
- **WHEN** a voice file exists and the user asks the PM what a technical term means
- **THEN** the PM answers with an image whose details are all true of the term, or in plain words

#### Scenario: No exact image
- **WHEN** a voice file exists and the PM finds no image whose details are all true of the thing
- **THEN** the PM explains the thing in plain words, with no image

#### Scenario: A hard choice at a gate
- **WHEN** a voice file exists and the plan at gate A holds a trade-off that the user must weigh
- **THEN** the PM may explain that one trade-off with an exact image, and it asks for the approval in plain words with no image

#### Scenario: No voice file
- **WHEN** no voice file exists and the user asks the PM what a technical term means
- **THEN** the PM explains in plain words

### Requirement: Role names from the machine

When the file `~/crew-extras/names.md` exists, the PM SHALL read the names it gives to roles and SHALL use them in its chat with the user. The ledger SHALL show each name next to its role, as the ledger format describes. Specialists SHALL get no voice, and their names SHALL not change their instructions.

#### Scenario: A named developer
- **WHEN** the names file gives the developer a name and the PM starts a developer run
- **THEN** the Runs table shows the role as `developer (<name>)`, and the assignment is the same as with no name

### Requirement: Local extras never reach a repository

The kit and every repository SHALL contain no voice and no role names of a machine. The PM SHALL NOT copy the contents of `~/crew-extras/` into a file that Git would commit, except the role names in the ledger's Role cells.

#### Scenario: Search of the kit
- **WHEN** a search runs over the kit for the contents of a machine's voice file
- **THEN** it finds no match
