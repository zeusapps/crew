# Bug hunt report: <change> / <round>

Template only: replace placeholders with actual evidence. Write to the orchestrator-reserved path; retain previous reports.

## Review target

- Reviewer / role: <identity> / bug-hunter
- Client / version / mode / model (resolved ID): <observed values, for example client name, version, mode, and the resolved model ID rather than an alias; or explicitly unavailable>
- Date: <UTC timestamp>
- Change root / assignment: <resolved root and assignment ID>
- Task and requirement references: <IDs and change-relative links>
- Scope and relevant neighboring paths: <explicit paths>
- Baseline commit: <commit>
- Implementation identity: <`review-identity.ps1` output before the hunt: HEAD, manifest, diff SHA-256, untracked hashes, summary line>
- Before/after identity: <the same command after the hunt and the comparison, or unexpected differences>
- Prior reports / rechecked findings: <relative links and IDs, or none>

## Hunt performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| <input / state / timing / failure of a dependency / other> | <inspection or exact trial> | <specific observation or relative link> | <result or not applicable/not performed with reason> |

## Findings

State **No findings** explicitly when applicable. Otherwise repeat:

### <BUG-ID>: <title>

- Severity: <critical / warning / suggestion>
- Related task / requirement: <IDs>
- Locations: <repository-relative paths and lines at reviewed identity>
- Trigger: <the input, state or failure, and the path through the code that reaches the break>
- Effect: <what the user or the data suffers when the break happens>
- Prevention: <bounded recommendation, sized to the profile's "Scope of robustness">
- Evidence type: <trial result / source observation>
- Verification plan: <how to run the trigger again after the fix>
- Relationship: <existing/canonical finding ID if repeated or duplicate>

## Notes

Risks with no trigger. A note is not a finding and needs no fix. State **No notes** when applicable.

- <risk, the place, and why no trigger was found>

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| <existing ID> | <identity> | <the trigger run again and its result> | <verified / still failing / not performed> |

## Assessment and limitations

<Scope covered, trials not performed, unexpected writes, and decisions needed. The orchestrator owns triage and ledger status.>
