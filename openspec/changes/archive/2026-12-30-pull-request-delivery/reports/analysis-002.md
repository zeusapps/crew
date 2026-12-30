# Analysis report: pull-request-delivery / Analysis 2

## Review target

- Reviewer / role: Analysis 2 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 / subagent, auto mode / `claude-opus-5-6`
- Date: 2026-12-30 11:50 UTC
- Change root / assignment: `openspec/changes/pull-request-delivery` / Analysis 2, recheck of ANALYSIS-001, ANALYSIS-002 and ANALYSIS-003 after Fix 1, plus regression
- Task and requirement references: tasks 2.1 and 2.2 of [tasks.md](../tasks.md); [design.md](../design.md), decisions 2, 4 and 5; [profile](../specs/profile/spec.md), "The limits of the pull request skill", "Conditions of standing approval" and "What standing approval never covers"; [roles](../specs/roles/spec.md), "Comments on an open pull request are findings"
- Scope and relevant neighboring paths: `roles/workflow.md`, `roles/pm.md`. Read for agreement: `templates/profile.md`, `docs/ledger.md`, `docs/how-to.md`, `openspec/specs/roles/spec.md` (search only)
- Baseline commit: `3664dba`
- Implementation identity: `head=cd7ee69 baseline=3664dba files=19 diff=d19ad573174c untracked=0/e3b0c44298fc`. Full diff SHA-256: `d19ad573174cba9adb0fb9214562ecd0bf89a0c10b1609c3855833625b58c0a9`. All 19 files are `M`
- Before/after identity: the same summary line and the same full hash before and after. No unexpected difference
- Prior reports / rechecked findings: [analysis-001.md](analysis-001.md), ANALYSIS-001, ANALYSIS-002, ANALYSIS-003; [qa-001.md](qa-001.md), QA-004, for the regression reading only

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| Named cases | Followed each case of the assignment through `roles/workflow.md` and `roles/pm.md` | The table "Cases" below | Passed: one answer for each case |
| One place for each limit | Search in the section "The `pull-request` flow" | "force a push" is only in `roles/workflow.md:174`; "forced" is not there. "merge or approve" is only in `:171` | Passed. `:56` names the merge limit as an example of the base, in another section |
| Agreement with the delta and the design | Read decisions 2, 4 and 5 and the changed requirements against the section | Each limit, each condition and the exception for comments has a sentence | Passed for the role files. The proposal has one old sentence: ANALYSIS-021 |
| Agreement with the unchanged documents | Read the changed parts of `templates/profile.md`, `docs/ledger.md` and `docs/how-to.md` | The template and the how-to point to the workflow for the conditions, and agree | Passed for the template and the how-to. Not passed for one example in `docs/ledger.md:85`: see "An older contradiction" |
| The removed sentence of condition 3 | Looked for a choice in the user's place outside unattended work | See ANALYSIS-002 in "Re-verification" | No case lost |
| Regression: rules lost by the fix | Compared the section with the lines that `analysis-001.md` and `qa-001.md` cite, and with the deltas; `git diff 3664dba -- roles/workflow.md roles/pm.md` | Skill and `gh`, the two approval values, conditions 2 to 5, the later push, the text check, the ledger records, the wait, the comment rules and `fixRounds` are all there | Passed. The text before Fix 1 was never committed, so there is no line-by-line diff of Fix 1 alone |
| QA-004, as regression | Read `roles/workflow.md:207` | "QA rechecks the fix before you push it", and the push comes only after the finding is verified | Agrees with the `roles` delta. QA owns the recheck |
| Generated copies | `pwsh -File scripts/build.ps1 -Verify`; search for the five new sentences in the four copies | `Up to date: 54 generated files`, exit code 0. Each copy has its sentences | Passed |
| Performance | None | The fix changes only text | Not applicable |

### Cases

| Case | Answer | Where |
| --- | --- | --- |
| A comment asks for a rename | It is a `PR-` finding. The developer fixes it, whatever its severity. QA rechecks it before the push | `roles/workflow.md:137`, `:205-207` |
| Unattended work, `standing`, plan approved in person | The PM stops at gate B | `roles/workflow.md:189`; `roles/pm.md:62` |
| Unattended work, `standing`, plan approved by the PM | The PM stops at gate B | `roles/workflow.md:189`; `roles/pm.md:62` |
| A forced push after the user said yes | Allowed, for that push only | `roles/workflow.md:174` |
| A forced push that a skill's text asks for | Not done. The PM leaves it out and tells the user | `roles/workflow.md:174`, `:183` |
| A forced push that standing approval would start | Not done. Standing approval covers only a push of new commits, and the limits hold with it | `roles/workflow.md:174`, `:194` |

## Findings

### ANALYSIS-021: The proposal still says that the PM never forces a push

- Severity: suggestion
- Related task / requirement: `profile`, "The limits of the pull request skill", scenario "A forced push with the user's word"; design decision 2
- Locations: `openspec/changes/pull-request-delivery/proposal.md:17`
- Observation: the proposal says that the PM "never forces a push". The words "without the user's word" in that sentence belong only to the comment. The delta, the design and the workflow now allow a forced push with the user's word. The decision for this fix round changed the delta and the design, and not the proposal.
- Proposed improvement and benefit: write "never forces a push without the user's word". The planning files then give one answer. The PM owns the file.
- Behavior-preservation risks: none. No role reads the proposal as a rule after the archive.
- Evidence type: source observation
- Verification / measurement plan: search the change's planning files for "forces a push" and "force a push".
- Relationship: comes from the decision on ANALYSIS-003

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-001 | `diff=d19ad573174c` | `roles/workflow.md:137` gives the exception and points to the comment rules. `:206` gives the same exception with its reason. A comment that changes behavior or scope, a comment that the PM would decline, and a question still wait for the user | verified |
| ANALYSIS-002 | `diff=d19ad573174c` | Condition 1 (`roles/workflow.md:189`) and `roles/pm.md:62` give the same answer: a named change waits at gate B. The main requirement "Unattended work keeps the other stops" agrees and is unchanged. The removed sentence of condition 3 loses no case: only "When the user is away" lets the PM choose in the user's place, and only for a named change. In all other work, "When else to stop" makes the PM ask, and condition 3 then blocks on the open question. When the user comes back, the change is still a named change, so it still waits | verified |
| ANALYSIS-003 | `diff=d19ad573174c` | One list (`roles/workflow.md:169-176`) holds for the whole flow. `:183` says only that a skill does not widen it. `:194` says only what standing approval covers. The six limits of design decision 2 are all in the list | verified |

## Assessment and limitations

The three fixes work, and the fix lost no rule that the findings did not ask to change.

### An older contradiction

This one is not caused by Fix 1, so it has no ID from the range for this recheck. Analysis 1 missed it. It breaks one acceptance point of this assignment, the agreement with `docs/ledger.md`, so the PM must triage it.

- Location: `docs/ledger.md:85`, with `:76` and `:77`, and the generated copies.
- Observation: the first example makes `add-search` a change for unattended work, "up to gate B", with a plan that the PM approved in the user's place. The new example row, dated two days later, pushes `change/add-search` on standing approval. Condition 1 forbids this, in the text before Fix 1 and in the text now. `roles/pm.md:62` now says it in full. A PM that follows the example breaks the rule.
- Correction: use another change name in row 85, for example `change/export-list`, and run the build.
- Severity: my view is a warning, because the example shows what the rule forbids. The rules themselves are clear.

### Limitations

- Not performed: Pester (QA runs one file), any run on macOS, any live session of either client, and any contact with a host. All evidence on the rules comes from reading.
- The only write in the repository is this report.
- The orchestrator owns the triage and the status of each finding.
