Ledger format: 1

# Ledger: <change>

PM-owned ledger. Only the PM writes it. The rules for each section, including what the PM may rewrite, are in the ledger format, `docs/ledger.md` in the kit.

## Now

- Updated (UTC): <timestamp>
- Stage: <stage number and name, or Gate A / Gate B; then what is running>
- Target: <baseline commit and review identity>
- Waiting for the user: <what, or nothing>
- Next: <the next step>

## Current orchestrator

- Client / version: <client and version>
- Session identity: <session ID or name>
- Since (UTC): <timestamp>
- Previous owner: <client / session identity, or none>

## User decisions

| Date (UTC) | Decision | Effect |
| --- | --- | --- |
| <timestamp> | <what the user decided, gates included> | <what may start or must stop> |

## Runs

| Run | Role | Client / model | Override reason | Scope | Base | Started (UTC) | Ended (UTC) | Outcome | Outputs | Reserved IDs |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| <run name> | <role> | <client and version / resolved model ID> | <reason, or none> | <task IDs or target> | <commit and identity> | <timestamp> | <timestamp, empty while running> | <running / handed off / partial / failed start / stopped: usage limit / stopped: outage / stopped: PM; not recorded for migrated runs only> | <report or evidence paths> | <range for each finding prefix, or none> |

## Findings

Open <n> · deferred <n> · verified <n> · dismissed <n> · duplicate <n>

| ID | Source | Task / requirement | Severity | Blocking | Status | Owner | Verified by |
| --- | --- | --- | --- | --- | --- | --- | --- |
| <ID> | <relative report link> | <IDs> | <critical / warning / suggestion> | <yes or no, with the reason> | <reported / assigned / awaiting-verification / verified / awaiting-user-decision / dismissed / duplicate / deferred> | <run or unassigned> | <report link or pending> |

If there are no findings, say so after reviewing the reports of the review settings. Do not use the placeholder row as a real finding.

## History

### <timestamp> · <event>

- <finding ID or run>: <what happened and why>

## Follow-ups

| ID | What | Moved to |
| --- | --- | --- |
| <deferred finding ID> | <what is left> | <where it went> |

## Completion

- Current reports: <relative links and the target they cover>
- Acceptance: <satisfied or remaining criteria, with evidence>
- Findings: <counts by state; all findings accounted for>
- Gaps not verified: <exact system or client, operation, and the proof or fallback; unverified otherwise>
- Commit: <SHA and branch, or not yet committed> and its CI run: <result or not run>
- OpenSpec tasks: <verified tasks and remaining work>
