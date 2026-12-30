# QA report: <change> / <round>

Template only: replace placeholders with observed evidence. Do not describe this template as an executed check. Write to the orchestrator-reserved path; never overwrite an earlier round.

## Review target

- Reviewer / role: <identity> / QA
- Client / version / mode / model (resolved ID): <observed values, for example client name, version, mode, and the resolved model ID rather than an alias; or explicitly unavailable>
- Date: <UTC timestamp>
- Change root / assignment: <resolved root and assignment ID>
- Task and requirement references: <IDs and change-relative links>
- Scope: <explicit implementation paths>
- Baseline commit: <commit>
- Implementation identity: <`review-identity.ps1` output before the review: HEAD, manifest, diff SHA-256, untracked hashes, summary line>
- Before/after identity: <the same command after the review and the comparison, or unexpected differences reported below>
- Prior reports / rechecked findings: <relative links and IDs, or none>

## Checks and coverage

| Scenario / task | Command or observation | Evidence type | Result | Evidence / limitation |
| --- | --- | --- | --- | --- |
| <scenario> | <exact command or manual steps> | <automated test / manual trial / live observation> | <passed / failed / not performed / not applicable> | <relative evidence link or reason> |

Cover the assignment's applicable platform, concurrent-use, and error cases. State which operating system each check ran on and, for AI features, which client (Claude Code, Codex, or both) it covers. Include a committable content hygiene row naming the searched paths and patterns, with the result. Include a row for the reading of added text for quotes of the user and private context, naming the files read, with the result. Explain unavailable/non-applicable checks. A source inspection is not an executed functional test. Screenshot links use `../screenshots/<name>.png`. Link each screenshot that you take.

## Heuristics

Every row is required. Mark each passed, failed, not performed, or not applicable, with a reason tied to the target. In a light review (the assignment names it; the `team` policy defines it), mark every row not applicable with that reason.

| Heuristic | What was exercised | Evidence type | Result | Reason |
| --- | --- | --- | --- | --- |
| Time passes (later day, midnight, daylight-saving boundary, remembered relative values) | <steps> | <automated test / manual trial / live observation> | <passed / failed / not performed / not applicable> | <relative evidence link or reason> |
| State grows (long-lived and accumulated state, size limits, behavior at the limit) | <steps> | <type> | <result> | <reason> |
| Input focus (shortcuts inside inputs, textareas, selects, dialogs) | <steps> | <type> | <result> | <reason> |
| Scope filters (results, counts, and notices match the selection) | <steps> | <type> | <result> | <reason> |
| Residue (review markers, fixture text, test notes in committed documents) | <searched paths and patterns> | inspection | <result> | <hits or none> |
| Errors, invalid input, parsers and environment (unknown or stale identifiers, invalid values, parser edge cases, executable lookup) | <steps> | <type> | <result> | <reason> |

## Findings

State **No findings** explicitly when applicable. Otherwise repeat:

### <QA-ID>: <title>

- Severity: <critical / warning / suggestion>
- Related task / requirement: <IDs>
- Location: <repository-relative path and line, at reviewed identity>
- Expected / actual: <specific behavior>
- Reproduction: <steps or exact command>
- Evidence: <result and relative supporting links>
- Recommended correction: <actionable advice; no implementation edits>
- Relationship: <existing/canonical finding ID if repeated or duplicate>

## Re-verification

| Finding ID | Corrected target | Check and evidence | Outcome |
| --- | --- | --- | --- |
| <existing ID> | <identity> | <command/result or relative link> | <verified / still failing / not performed> |

## Assessment and limitations

<Acceptance covered, remaining gaps, unexpected writes, and decisions needed. Return findings to the orchestrator; do not edit the ledger or declare developer-reported fixes closed.>
