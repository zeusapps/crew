# Ledger format

Version 1, proposed. It is based on the `findings.md` ledgers of Switchyard, WorkLog and Bell Tower, with the improvements from the 2026-12-18 analysis.

Each change has one ledger: `reports/ledger.md` in the change folder. It has three jobs:

1. **Resume.** A new session, in either client, continues from the ledger after a usage limit, an outage or a hand-off. It does not need the previous conversation.
2. **Decide.** It keeps every decision, by the user or the PM, with its reason.
3. **Learn.** It records which role and model ran each assignment and how the assignment ended. This is the evidence for changing the process or a role's default model.

## Rules

- Only the PM writes the ledger. Specialists read the parts their assignment names.
- The PM **rewrites** two sections: **Now** and **Current orchestrator**. It also updates the state cells in the tables and the counts line, and moves a finding's row when its status puts it in another group (open, deferred or closed). Everything else is only added to. Earlier text is never removed or changed. The one exception is redacting a secret or personal data, which is recorded without the value.
- Each run gets its row **before** it starts, with the outcome `running`. When the run returns, the PM fills in the end time and the outcome.
- Finding IDs carry the role's prefix: `QA-`, `ANALYSIS-`, `BUG-`. The PM reserves a range in the run's row before concurrent runs start. An ID or a range is never used again, even after an interruption.
- Reports and screenshots are never edited after they are written. The ledger links to them and does not copy them.
- The ledger contains no secrets and no personal data. In overlay mode it stays on the machine and is never committed to the team's repository.

## Resuming

A new session reads these parts, in this order, before it assigns any work:

1. **Now**
2. **Current orchestrator**. If it names another session that may still be active, ask the user before taking over.
3. Runs with the outcome `running`. Each one was interrupted: check its outputs and the target identity, then record its real outcome.
4. Open findings in the summary.

It reads History only for the findings it triages.

## Sections

The sections come in this order. Each heading is fixed, so a session can read one section without reading the whole file.

### Now

Rewritten at every change of state. At most 15 lines.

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

## Changes from the current `findings.md`

| Change | Reason |
| --- | --- |
| A Now block replaces `handoff.md` | One place for the state to resume from, rewritten and never stale |
| Gates become User decisions | Gate approvals and other instructions from the user are kept in one dated log |
| The assignment table becomes Runs, with start, end, base and outcome | A count of interruptions and early returns for each model and role |
| Open findings come first, with a counts line | The PM reads what needs action and skips 50 closed rows |
| History is a dated event log that names finding IDs | One entry for each event instead of one block for each finding |
| Follow-ups at closing | Deferred findings are not lost when the change is archived |
| The file is `ledger.md` | It records more than findings |
