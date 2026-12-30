# Ledger format

Each change has one ledger: `reports/ledger.md` in the change folder. The template is `templates/ledger.md`. It has three jobs:

1. **Resume.** A new session, in either client, continues from the ledger after a usage limit, an outage or a hand-off. It does not need the previous conversation.
2. **Decide.** It keeps every decision, by the user or the PM, with its reason.
3. **Learn.** It records which role and model ran each assignment and how the assignment ended. This is the evidence for changing the process or a role's default model.

## Version line

The first line of a ledger is its format version, as plain text before the `#` heading:

```markdown
Ledger format: 1
```

The first line of the template is the current version. A ledger is current when its first line is the same as the template's first line. The generated copies of the template also start with this line.

## Rules

- Only the PM writes the ledger. Specialists read the parts their assignment names.
- The PM **rewrites** two sections: **Now** and **Current orchestrator**. It also updates the state cells in the tables and the counts line, and moves a finding's row when its status puts it in another group (open, deferred or closed). Everything else is only added to. Earlier text is never removed or changed. The one exception is the redaction of a hygiene finding, which is recorded without the value.
- Each run gets its row **before** it starts, with the outcome `running`. When the run returns, the PM fills in the end time and the outcome.
- Finding IDs carry the role's prefix: `QA-`, `ANALYSIS-`, `BUG-`. `PR-` is the prefix that the PM gives to a comment on a pull request. The Source cell of such a finding holds the link of the comment. The PM reserves a range in the run's row before concurrent runs start. An ID or a range is never used again, even after an interruption.
- Reports and screenshots are never edited after they are written. The ledger links to them and does not copy them.
- The ledger follows the hygiene rules of the role contract, in overlay mode too. In overlay mode it stays on the machine and is never committed to the team's repository.

## Resuming

A new session follows the resume order in "The loop" of the PM role before it assigns any work.

## Sections

The sections come in this order. Each heading is fixed, so a session can read one section without reading the whole file.

### Now

Rewritten at every change of state. At most 15 lines.

The Stage line starts with the number and name of a stage of the PM loop (`1. Plan`, `2. Build`, `3. Review`, `4. Triage`, `5. Accept`, `6. Close`), or with `Gate A` or `Gate B` while the change waits for the user. While a pull request is open (the `pull-request` flow, after the push), the line is `6. Close; waiting for the pull request <link>`. After a push on standing approval, the line goes from `5. Accept` to this line. It may add what is running. `crew check` warns when the line starts in another way.

```markdown
## Now

- Updated (UTC): 2026-12-18 14:05
- Stage: 3. Review of area 2 (QA 3, Analysis 2 running)
- Target: baseline `aaaeca6`, identity `files=7 diff=3c541d80ebb1 untracked=0`
- Waiting for the user: nothing
- Next: triage QA 3 and Analysis 2, then fix round 1 for area 2
```

### Current orchestrator

The same fields as today: client and version, session identity, since (UTC) and previous owner. The marker is advisory and does not lock anything.

### User decisions

One row per decision, newest last. Gate A and gate B are rows here too.

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-16 10:12 | Gate A: plan approved, build it one area at a time | Areas 1 to 4 may start |
| 2026-12-17 09:30 | Stop after the area 3 commit | No area 4 until the user says so |

A choice that the PM makes in the user's place (see "When the user is away" in the `approvals` policy) has its own row:

- The row starts with `In the user's place:`.
- It gives the choice and the main other option.
- Never word it as the user's own decision.
- When the user keeps or changes the choice, add a row for that decision. The row of the choice stays as it was.

In this example, the first row paraphrases the permission for unattended work, with the named change and a limit:

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-20 22:00 | The user allows the PM to plan and build `add-search` while the user is away, with no change to the database | Unattended work on `add-search`, up to gate B |
| 2026-12-20 22:30 | In the user's place: Gate A, plan approved. The other option: wait for the user | Build may start |
| 2026-12-21 01:10 | In the user's place: search as you type. The other option: search on Enter | Build uses search as you type |
| 2026-12-21 08:20 | Search on Enter | Change it in `add-search` before the push |

A push and a pull request on standing approval have their own row. It starts with `Standing approval:`, so that it does not read as a decision of that moment:

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| 2026-12-22 14:10 | Standing approval: the profile allows the push and the pull request without gate B | Pushed `change/export-list` and opened the pull request |

### Runs

One row per agent run, including runs that failed to start.

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Build 1 | developer | Claude Code 2.1.352 / claude-sonnet-5-5 | none | Area 1: tasks 1.1-1.4 | `27b5165` | 2026-12-16 10:20 | 2026-12-16 11:05 | handed off | handoff in History | none |
| QA 1 | qa | Codex 0.178.0 / gpt-6-luna | none | Milestone, area 1 | `27b5165` + identity | 2026-12-16 11:10 | | running | `qa-001.md` | QA-001-020 |

The outcome is one of these values:

| Outcome | Meaning |
| --- | --- |
| `running` | Started and not returned yet. On resume, this means the run was interrupted |
| `handed off` | Finished with a stable target or a complete report |
| `partial` | Returned before finishing its scope |
| `failed start` | Returned without doing any work |
| `stopped: usage limit` | Stopped by a usage limit |
| `stopped: outage` | Stopped by a service outage or a network failure |
| `stopped: PM` | The PM or the user stopped it |
| `not recorded` | The outcome is not known. Only `crew migrate` writes it, for a run that it took from an older ledger |

The model is the resolved model ID, not an alias. When the machine gives roles names, the Role cell shows both, for example `qa (Name)`.

### Findings

A line of counts, then one row per finding. Open findings come first, deferred findings next, and closed findings last.

```markdown
Open 2 · deferred 11 · verified 52 · dismissed 5 · duplicate 5
```

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| QA-116 | [QA 9](qa-009.md) | 4.3 | warning | Yes: the notice must stay 10 seconds | awaiting-verification | Build 9 | pending |

- Severity: `critical`, `warning` or `suggestion`. Blocking is recorded on its own. A severity never makes missing required behavior non-blocking.
- Status: `reported`, `assigned`, `awaiting-verification`, `verified`, `awaiting-user-decision`, `dismissed`, `duplicate` or `deferred`.
- Only the PM sets `verified`, and only with an independent report. A developer never verifies its own fix.

### History

Dated entries, newest last. Each entry is one event: a triage, an assignment, a hand-back, a recheck, an interruption or a resume. Each entry names the finding IDs it concerns, so a search for an ID finds its whole history.

```markdown
### 2026-12-17 16:40 · Analysis 6 triage

- ANALYSIS-081: fix. Idle motion comes in short gestures with still pauses at every size.
- ANALYSIS-086: deferred. Task 4.2 asks for the poses in three sizes.
- ANALYSIS-091: dismissed. Task 4.1 asks for the invalid value case.
```

### Follow-ups

Filled when the change closes. One row per deferred finding, with where it went. The PM copies each one to the project's follow-up list and links back to the finding.

| ID | What | Moved to |
| --- | --- | --- |
| ANALYSIS-088 | Merge the two mascot state tables | Roadmap follow-ups, before step 6 |

### Completion

The reports for the current target, acceptance with evidence, counts of findings, gaps that are not verified with the system or client they need, the commit and its CI run, and the reconciliation of OpenSpec tasks.

## Migration

A ledger that is missing or is not current is converted once with `crew migrate <change folder>`, before any other work in the change. The script keeps the older text word for word in a section "Before format 1" after Completion. It fills the Current orchestrator, Runs and Findings sections where it can read the older ledger. It marks each Runs value that it cannot rebuild as `not recorded`. It runs no Git command. The PM then fills the Now block and the User decisions from the older text and adds a History entry for the migration.

### How a migration reads older states and statuses

A run state is lowercased and split into words (letters only). The first rule that matches gives the outcome:

1. The first word is `reserved`, `assigned` or `running`: `running`. This rule comes first, so `assigned; ... handed off ...` stays `running`. An older ledger wrote the latest state first.
2. A word is `partial` or `blocked`: `partial`.
3. A word is `cancelled` or `canceled`: `stopped: PM`.
4. The first word is `returned` or `accepted`, or the words hold `handed off`: `handed off`.
5. Otherwise: `not recorded`. The state is listed in "Not read".

The Summary table may name its columns `Source report(s)` or `Source`, and `Blocking decision` or `Blocking`. The first heading that the older table has wins.

A finding status that is not known as a whole is read by its first word (letters and hyphens), for example `duplicate of ANALYSIS-040` gives `duplicate`. The "Not read" line lists the shortened statuses. The full old text stays in "Before format 1". A status with an unknown first word is counted as open and listed. The items of "Not read" come in the same order on every run; a missing section is listed in the order of the older format: Current orchestrator, Assignments and reservations, Summary.
