# Analysis report: pull-request-delivery / Analysis 3

## Review target

- Reviewer / role: Analysis 3 / code-analyzer
- Client / version / mode / model (resolved ID): Claude Code 2.1.358 / subagent, auto mode / `claude-opus-5-6`
- Date: 2026-12-30 11:54 UTC
- Change root / assignment: `openspec/changes/pull-request-delivery` / Analysis 3, recheck of ANALYSIS-022 and ANALYSIS-021 after Fix 2, plus regression
- Task and requirement references: [design.md](../design.md), decisions 2 and 4; [profile](../specs/profile/spec.md), "The limits of the pull request skill", "Conditions of standing approval" and "What standing approval never covers"
- Scope and relevant neighboring paths: `docs/ledger.md` and its copies in `plugin/docs/` and `codex/crew/docs/`; [proposal.md](../proposal.md); the section "The `pull-request` flow" of `roles/workflow.md`. Search only: `roles/`, `docs/`, `templates/`
- Baseline commit: `3664dba`
- Implementation identity: `head=cd7ee69 baseline=3664dba files=19 diff=e3eaef9a7cd2 untracked=0/e3b0c44298fc`. Full diff SHA-256: `e3eaef9a7cd275a24f867f296f0c92e8f5ef8a2da0dd018ee1157de897d8dd93`. All 19 files are `M`
- Before/after identity: the same summary line and the same full hash before and after. No unexpected difference. The planning files are not in this identity
- Prior reports / rechecked findings: [analysis-002.md](analysis-002.md), ANALYSIS-021 and the point "An older contradiction", which the PM gave the ID ANALYSIS-022

## Analysis performed

| Area | Method / command | Evidence | Outcome / limitation |
| --- | --- | --- | --- |
| The example row | Read all of `docs/ledger.md`; `git diff 3664dba -- docs/ledger.md` | `docs/ledger.md:85` names `change/export-list` | Passed |
| Other examples | Search of `roles/`, `docs/` and `templates/` for `export-list`, `add-search`, `Standing approval:`, "Pushed" and "opened the pull request" | `export-list` is only in the row and its two copies. No other example row shows a push or a pull request on standing approval | Passed. Agrees with the developer's search |
| A forced push | Search for "force" in the planning files, `roles/`, `docs/` and `templates/`, then reading | The table under "Re-verification" | Passed |
| Regression: Fix 2 changed only the row | In a temporary clone outside the repository, put `change/add-search` back in the row of the three files, and ran `review-identity.ps1` | The full diff hash is `d19ad573174cba9adb0fb9214562ecd0bf89a0c10b1609c3855833625b58c0a9`, the exact hash of the target before Fix 2 | Passed. Nothing else in the 19 files changed. The clone is deleted |
| Regression: generated copies | `pwsh -File scripts/build.ps1 -Verify`; diff of each copy with the source | `Up to date: 54 generated files.`, exit code 0. Each copy differs from the source only by the generated header | Passed |
| Regression: build tests | `Invoke-Pester -Path tests/Build.Tests.ps1` | 19 passed, 0 failed, 0 skipped. No `testResults.xml` is left | Passed |
| Performance | None | The fix changes only text | Not applicable |

## Findings

**No findings.** Fix 2 caused no regression and no contradiction. No ID of the range ANALYSIS-031 to ANALYSIS-040 is used.

## Re-verification

| Finding ID | Corrected target | Independent evidence | Outcome |
| --- | --- | --- | --- |
| ANALYSIS-022 | `diff=e3eaef9a7cd2` | The unattended change of the first example is `add-search` (`docs/ledger.md:76-79`). The row for standing approval (`:85`) names another change, `export-list`, which no other example names. So no example breaks condition 1 (`roles/workflow.md:189`) | verified |
| ANALYSIS-021 | `proposal.md`, read on 2026-12-30; not in the review identity | `proposal.md:17` now says that without the user's word the PM never forces a push. This is the same rule as the delta (`specs/profile/spec.md:37`, with the scenario at `:43-45`), design decision 2 (`design.md:55`) and the workflow (`roles/workflow.md:174`). Standing approval never covers a forced push in the design (`design.md:89`), in the delta (`specs/profile/spec.md:85`, `:95-97`) and in the workflow (`:194`, through the limits) | verified |

## Assessment and limitations

Both corrections do what the findings asked, and each acceptance point of the assignment holds.

- One note for the PM, with no ID, because Fix 2 did not cause it: `brief.md:51` still says that no rule lets the PM force a push, without "without the user's word". The brief is not one of the four texts of the acceptance point. It changes no outcome here.
- Not performed: the full Pester suite, any run on macOS, any live session of either client, and any contact with a host.
- The whole change was not read again, as assigned.
- The only write in the repository is this report.
- The orchestrator owns the triage and the status of each finding.
